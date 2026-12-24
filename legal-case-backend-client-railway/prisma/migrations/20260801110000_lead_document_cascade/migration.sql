-- Add ON DELETE CASCADE to lead_documents.lead_id foreign key so deleting a lead
-- automatically removes its quarantined lead_documents rows instead of failing.
ALTER TABLE `lead_documents` DROP FOREIGN KEY `lead_documents_lead_id_fkey`;

ALTER TABLE `lead_documents`
  ADD CONSTRAINT `lead_documents_lead_id_fkey`
  FOREIGN KEY (`lead_id`) REFERENCES `leads`(`id`)
  ON DELETE CASCADE ON UPDATE CASCADE;
