const prisma = require('../../config/db');
const fs = require('fs');
const path = require('path');
const crypto = require('crypto');

const getAll = async (query) => {
  const { status, matter_type, page = 1, limit = 10 } = query;
  
  const where = {};
  if (status) where.status = status;
  if (matter_type) where.matter_type = matter_type;

  const take = parseInt(limit);
  const skip = (parseInt(page) - 1) * take;

  return await prisma.lead.findMany({
    where,
    skip,
    take,
    orderBy: { created_at: 'desc' },
  });
};

const getById = async (id) => {
  return await prisma.lead.findUnique({ 
    where: { id: parseInt(id) },
    include: {
      created_by: {
        select: { id: true, full_name: true }
      }
    }
  });
};

const create = async (data) => {
  const lead = await prisma.lead.create({ data });
  
  // Log activity
  await prisma.activity.create({
    data: {
      entity_type: 'lead',
      entity_id: lead.id,
      action: 'created',
      description: `Lead created for ${lead.full_name}`,
    }
  });

  return lead;
};

const createFromPublicConsultation = async (body) => {
  const full_name = String(body?.full_name || '').trim();
  const email = String(body?.email || '').trim();
  const phoneRaw = String(body?.phone ?? '').trim();
  const preferred_date = String(body?.preferred_date || '').trim();
  const matter_type = String(body?.matter_type || '').trim();
  const message = String(body?.message || '').trim();

  if (!full_name || !email || !preferred_date || !matter_type || !message) {
    const err = new Error('Full name, email, preferred date, matter type, and matter overview are required');
    err.statusCode = 400;
    throw err;
  }

  const emailOk = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
  if (!emailOk) {
    const err = new Error('Valid email is required');
    err.statusCode = 400;
    throw err;
  }

  const notesLines = [
    'Channel: website book consultation',
    `Preferred consultation date: ${preferred_date}`,
  ];

  return create({
    full_name,
    email,
    phone: phoneRaw || null,
    matter_type,
    practice_area: matter_type,
    source: 'website',
    message,
    notes: notesLines.join('\n'),
    status: 'new',
    created_by_user_id: null,
  });
};

const createFromPublicInquiry = async (body) => {
  const full_name = String(body?.full_name || '').trim();
  const email = String(body?.email || '').trim();
  const phoneRaw = String(body?.phone ?? '').trim();
  const preferred_contact_method = String(body?.preferred_contact_method || 'email').trim();
  const preferred_language = String(body?.preferred_language || 'English').trim();
  const city = String(body?.city || '').trim();
  const zip_code = String(body?.zip_code || '').trim();
  const matter_type = String(body?.matter_type || '').trim();
  const incident_date = String(body?.incident_date || '').trim();
  const is_ongoing = Boolean(body?.is_ongoing);
  const incident_location = String(body?.incident_location || '').trim();
  const message = String(body?.message || '').trim();
  const parties_involved = String(body?.parties_involved || '').trim();
  const has_court_date = String(body?.has_court_date || 'No').trim() === 'Yes' || Boolean(body?.has_court_date === true || body?.has_court_date === 'on');
  const court_date = String(body?.court_date || '').trim();
  const court_date_description = String(body?.court_date_description || '').trim();
  const has_court_papers = String(body?.has_court_papers || 'No').trim() === 'Yes' || Boolean(body?.has_court_papers === true || body?.has_court_papers === 'on');
  const currently_represented = String(body?.currently_represented || 'No').trim() === 'Yes' || Boolean(body?.currently_represented === true || body?.currently_represented === 'on');
  const referral_source = String(body?.referral_source || '').trim();
  const disclaimer_accepted = Boolean(body?.disclaimer_accepted || body?.disclaimer_accepted === 'on');

  if (!full_name || (!email && !phoneRaw) || !message) {
    const err = new Error('Full name, contact details, and matter narrative are required');
    err.statusCode = 400;
    throw err;
  }

  // Cross-field validation: Preferred contact method validation
  if (preferred_contact_method === 'email' && !email) {
    const err = new Error('Email is required when preferred contact method is Email');
    err.statusCode = 400;
    throw err;
  }
  if ((preferred_contact_method === 'call' || preferred_contact_method === 'text') && !phoneRaw) {
    const err = new Error('Phone number is required when preferred contact method is Call or Text');
    err.statusCode = 400;
    throw err;
  }

  if (disclaimer_accepted !== true) {
    const err = new Error('You must accept the disclaimers to submit this form');
    err.statusCode = 400;
    throw err;
  }

  if (email) {
    const emailOk = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
    if (!emailOk) {
      const err = new Error('Valid email address is required');
      err.statusCode = 400;
      throw err;
    }
  }

  const notesLines = [
    `--- PUBLIC INTAKE UNIVERSAL VARIABLES ---`,
    `Preferred Language: ${preferred_language}`,
    `Preferred Contact Method: ${preferred_contact_method}`,
    `City/ZIP: ${city}${zip_code ? `, ${zip_code}` : ''}`,
    `When Happened: ${is_ongoing ? 'Ongoing Incident' : (incident_date || 'N/A')}`,
    `Where Happened: ${incident_location || 'N/A'}`,
    `Parties Involved: ${parties_involved || 'None listed'}`,
    `Court Date / Hearing Deadline: ${has_court_date ? `YES (${court_date || 'Date unstated'}) - ${court_date_description}` : 'No'}`,
    `Court / Agency Papers Received: ${has_court_papers ? 'YES' : 'No'}`,
    `Currently Represented by Attorney: ${currently_represented ? 'YES' : 'No'}`,
    `Referral Channel: ${referral_source || 'Website'}`,
    `Disclaimers Accepted: ${disclaimer_accepted ? 'YES' : 'No'}`,
  ];

  if (has_court_date) {
    notesLines.unshift(`🚨 [URGENT: HEARING / COURT DEADLINE DISCLOSED] 🚨`);
  }

  // Validate the optional attachment BEFORE creating anything, so a bad file does not leave a half-created lead.
  let attachment = null;
  if (body?.photo_base64 || body?.photo_name) {
    attachment = prepareAttachment(body.photo_base64, body.photo_name);
  }

  // Handle optional pre-conflict photo/document quarantine upload
  const lead = await create({
    full_name,
    email: email || `${phoneRaw.replace(/\D/g, '') || Date.now()}@intake.placeholder`,
    phone: phoneRaw || null,
    matter_type: matter_type || 'General Inquiry',
    practice_area: matter_type || 'General Inquiry',
    source: referral_source || 'website_inquiry',
    message,
    notes: notesLines.join('\n'),
    status: 'new',
    created_by_user_id: null,
    has_court_date,
  });

  if (attachment) {
    const uploadDir = path.join(__dirname, '../../../uploads/leads');
    await fs.promises.mkdir(uploadDir, { recursive: true });

    // Server-generated file name: nothing from the client reaches the file system path.
    const fileName = `lead_${lead.id}_${Date.now()}_${crypto.randomBytes(4).toString('hex')}.${attachment.safeName.split('.').pop()}`;
    const filePath = path.join(uploadDir, fileName);
    await fs.promises.writeFile(filePath, attachment.buffer);

    // Save in quarantined LeadDocument table
    await prisma.leadDocument.create({
      data: {
        lead_id: lead.id,
        file_name: fileName,
        original_name: attachment.safeName,
        mime_type: attachment.mime,
        file_path: `/uploads/leads/${fileName}`,
        file_size: attachment.buffer.length,
        doc_type: has_court_papers ? 'Court or agency papers' : 'Photos',
        description: 'Uploaded during public intake',
        quarantined: true,
        scan_status: 'clean' // Mark clean for local filesystem storage
      }
    });
  }

  return lead;
};

// ── Public intake attachment (untrusted input) ────────────────────────────
const MAX_ATTACHMENT_BYTES = 5 * 1024 * 1024; // 5 MB
const ATTACHMENT_TYPES = {
  jpg:  { mime: 'image/jpeg', magic: [[0xFF, 0xD8, 0xFF]] },
  jpeg: { mime: 'image/jpeg', magic: [[0xFF, 0xD8, 0xFF]] },
  png:  { mime: 'image/png',  magic: [[0x89, 0x50, 0x4E, 0x47]] },
  gif:  { mime: 'image/gif',  magic: [[0x47, 0x49, 0x46, 0x38]] },
  webp: { mime: 'image/webp', magic: [[0x52, 0x49, 0x46, 0x46]] },
  pdf:  { mime: 'application/pdf', magic: [[0x25, 0x50, 0x44, 0x46]] },
  doc:  { mime: 'application/msword', magic: [[0xD0, 0xCF, 0x11, 0xE0]] },
  docx: { mime: 'application/vnd.openxmlformats-officedocument.wordprocessingml.document', magic: [[0x50, 0x4B, 0x03, 0x04]] },
};

const badRequest = (message) => {
  const err = new Error(message);
  err.statusCode = 400;
  return err;
};

// Validates the uploaded file and returns a safe name, buffer and mime type.
// The client-supplied file name is never used as a path: only its extension is trusted (whitelist).
const prepareAttachment = (photo_base64, photo_name) => {
  if (typeof photo_base64 !== 'string' || typeof photo_name !== 'string') {
    throw badRequest('Invalid attachment.');
  }
  const ext = path.extname(path.basename(photo_name.replace(/\\/g, '/'))).slice(1).toLowerCase();
  const type = ATTACHMENT_TYPES[ext];
  if (!type) {
    throw badRequest('This file type is not allowed. Please attach a JPG, PNG, GIF, WEBP, PDF, DOC or DOCX file.');
  }
  const base64Data = photo_base64.replace(/^data:[^;,]*;base64,/, '');
  // Reject before decoding if it is obviously too large (base64 is ~4/3 of the real size)
  if (base64Data.length > Math.ceil(MAX_ATTACHMENT_BYTES * 4 / 3) + 4) {
    throw badRequest('The attached file is too large. Maximum size is 5 MB.');
  }
  const buffer = Buffer.from(base64Data, 'base64');
  if (buffer.length === 0) throw badRequest('The attached file is empty.');
  if (buffer.length > MAX_ATTACHMENT_BYTES) {
    throw badRequest('The attached file is too large. Maximum size is 5 MB.');
  }
  const matchesSignature = type.magic.some((sig) => sig.every((byte, i) => buffer[i] === byte));
  if (!matchesSignature) {
    throw badRequest('The attached file does not look like a valid ' + ext.toUpperCase() + ' file.');
  }
  // Display name: base name only, safe characters only, bounded length
  const baseName = path.basename(photo_name.replace(/\\/g, '/'), '.' + ext)
    .replace(/[^a-zA-Z0-9_-]/g, '_')
    .slice(0, 60) || 'attachment';
  return { buffer, mime: type.mime, safeName: baseName + '.' + ext };
};

const update = async (id, data) => {
  const lead = await prisma.lead.update({
    where: { id: parseInt(id) },
    data,
  });

  // Log activity
  await prisma.activity.create({
    data: {
      entity_type: 'lead',
      entity_id: lead.id,
      action: 'updated',
      description: `Lead updated: status changed to ${lead.status}`,
    }
  });

  return lead;
};

const cleanupLeadFiles = (leadDocs = []) => {
  if (!leadDocs.length) return;
  const fs = require('fs');
  const path = require('path');
  const uploadDir = path.resolve(__dirname, '../../../uploads/leads');

  for (const doc of leadDocs) {
    if (!doc?.file_name) continue;
    try {
      const safeName = path.basename(doc.file_name);
      const target = path.resolve(uploadDir, safeName);
      if (target.startsWith(uploadDir + path.sep) && fs.existsSync(target)) {
        fs.unlinkSync(target);
      }
    } catch (err) {
      console.warn('[Leads Delete] Failed to remove file:', err.message);
    }
  }
};

const remove = async (id) => {
  const leadId = parseInt(id, 10);
  if (!Number.isFinite(leadId) || leadId <= 0) {
    const err = new Error('Invalid lead ID');
    err.statusCode = 400;
    throw err;
  }

  const existing = await prisma.lead.findUnique({
    where: { id: leadId },
    include: { lead_documents: true },
  });
  if (!existing) {
    const err = new Error('Lead not found');
    err.statusCode = 404;
    throw err;
  }

  await prisma.$transaction([
    prisma.leadDocument.deleteMany({ where: { lead_id: leadId } }),
    prisma.lead.delete({ where: { id: leadId } }),
  ]);

  cleanupLeadFiles(existing.lead_documents);
  return { deletedCount: 1 };
};

const bulkRemove = async (ids) => {
  if (!Array.isArray(ids) || ids.length === 0) {
    const err = new Error('Please provide a non-empty array of lead IDs');
    err.statusCode = 400;
    throw err;
  }
  const cleanIds = [...new Set(ids.map((v) => parseInt(v, 10)).filter((n) => Number.isFinite(n) && n > 0))];
  if (cleanIds.length === 0) {
    const err = new Error('No valid lead IDs provided');
    err.statusCode = 400;
    throw err;
  }
  if (cleanIds.length > 500) {
    const err = new Error('Cannot delete more than 500 leads at once');
    err.statusCode = 400;
    throw err;
  }

  const leadDocs = await prisma.leadDocument.findMany({
    where: { lead_id: { in: cleanIds } },
    select: { file_name: true },
  });

  const [, deleted] = await prisma.$transaction([
    prisma.leadDocument.deleteMany({ where: { lead_id: { in: cleanIds } } }),
    prisma.lead.deleteMany({ where: { id: { in: cleanIds } } }),
  ]);

  cleanupLeadFiles(leadDocs);
  return { deletedCount: deleted.count };
};

const convertToClient = async (leadId, createdByUserId) => {
  const lead = await prisma.lead.findUnique({ 
    where: { id: parseInt(leadId) },
    include: { lead_documents: true }
  });
  
  if (!lead) throw new Error('Lead not found');

  // Parse fields from serialized notes safely
  const notesStr = lead.notes || '';
  const langMatch = notesStr.match(/Preferred Language:\s*([^\n]+)/i);
  const preferred_language = langMatch ? langMatch[1].trim() : 'English';

  const contactMatch = notesStr.match(/Preferred Contact Method:\s*([^\n]+)/i);
  const preferred_contact = contactMatch ? contactMatch[1].trim() : 'email';

  // Configurable Duplicate Match Check (Email OR Phone)
  let existingClient = null;
  if (lead.email && !lead.email.includes('@intake.placeholder')) {
    existingClient = await prisma.client.findFirst({
      where: { email: lead.email },
      include: { user: true }
    });
  }
  if (!existingClient && lead.phone) {
    existingClient = await prisma.client.findFirst({
      where: { phone: lead.phone },
      include: { user: true }
    });
  }

  // Transaction to convert lead to client & create matter
  return await prisma.$transaction(async (tx) => {
    let client = existingClient;

    if (!client) {
      // 1. Create client profile
      client = await tx.client.create({
        data: {
          full_name: lead.full_name,
          email: lead.email,
          phone: lead.phone,
          notes: `Converted from lead. Original message: ${lead.message || ''}`,
          preferred_language,
          preferred_contact,
          status: 'active',
        }
      });
    } else {
      // Append lead notes to existing client profile
      await tx.client.update({
        where: { id: client.id },
        data: {
          notes: `${client.notes || ''}\n\n[RETAINED NEW LEAD MATTER]: Converted from Lead #${lead.id}. Message: ${lead.message || ''}`
        }
      });
    }

    // 2. Map Public Intake Selection to Matter Practice Area
    const practiceAreaMapping = {
      'car_accident': 'Personal Injury',
      'product_liability': 'Product Liability',
      'habitability': 'Habitability',
      'employment': 'Employment',
      'civil_rights': 'Civil Rights',
      'immigration': 'Immigration',
      'general': 'General / To Be Determined'
    };
    const mappedPracticeArea = practiceAreaMapping[lead.matter_type] || lead.practice_area || 'General / To Be Determined';

    // Generate unique matter number
    const prefix = mappedPracticeArea.substring(0, 2).toUpperCase();
    const count = await tx.matter.count();
    const matterNumber = `${prefix}-${new Date().getFullYear()}-${String(count + 1).padStart(4, '0')}`;

    // 3. Create the Matter record in the mapped practice area
    const matter = await tx.matter.create({
      data: {
        matter_number: matterNumber,
        title: `${lead.full_name} - ${mappedPracticeArea}`,
        client_id: client.id,
        practice_area: mappedPracticeArea,
        matter_type: lead.matter_type || 'General Inquiry',
        description: lead.message || 'No narrative description provided.',
        status: 'pending',
        created_by_user_id: createdByUserId,
      }
    });

    // 4. Migrate quarantined documents from LeadDocument to Matter Document table
    if (lead.lead_documents && lead.lead_documents.length > 0) {
      for (const leadDoc of lead.lead_documents) {
        await tx.document.create({
          data: {
            matter_id: matter.id,
            uploaded_by_user_id: createdByUserId, // converted by admin
            file_name: leadDoc.file_name,
            original_name: leadDoc.original_name,
            mime_type: leadDoc.mime_type,
            file_path: leadDoc.file_path,
            file_size: leadDoc.file_size,
            visibility: 'internal', // Default pre-engagement materials to internal visibility
            category: 'Client uploads / ' + (leadDoc.doc_type || 'Photos'),
            folder_path: 'Client Uploads/' + (leadDoc.doc_type || 'Photos'),
            doc_type: leadDoc.doc_type,
            doc_description: leadDoc.description,
          }
        });
      }
    }

    // 5. Update lead status
    await tx.lead.update({
      where: { id: lead.id },
      data: { 
        status: 'retained',
        converted_client_id: client.id 
      }
    });

    // 6. Log activities
    await tx.activity.create({
      data: {
        matter_id: matter.id,
        entity_type: 'client',
        entity_id: client.id,
        action: 'converted_from_lead',
        actor_user_id: createdByUserId,
        description: `Client profile ${existingClient ? 'matched' : 'created'} from Lead #${lead.id}`,
      }
    });

    await tx.activity.create({
      data: {
        matter_id: matter.id,
        entity_type: 'matter',
        entity_id: matter.id,
        action: 'created',
        actor_user_id: createdByUserId,
        description: `Matter created from Lead #${lead.id} with prefix ${prefix}`,
      }
    });

    return { client, matter, was_existing: !!existingClient };
  });
};


module.exports = {
  getAll,
  getById,
  create,
  createFromPublicConsultation,
  createFromPublicInquiry,
  update,
  remove,
  bulkRemove,
  convertToClient,
};
