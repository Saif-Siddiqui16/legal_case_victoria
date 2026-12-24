const crypto = require('crypto');
const prisma = require('../../config/db');
const { generateToken } = require('../../utils/jwt');
const { REFRESH_TOKEN_DAYS, REFRESH_TOKEN_DAYS_SHORT } = require('../../config/env');

const DAY_MS = 24 * 60 * 60 * 1000;
// A just-rotated token may be presented again for a few seconds (e.g. two browser tabs
// refreshing at once). Outside this window, re-use of a rotated token is treated as theft.
const REUSE_GRACE_MS = 10 * 1000;

const unauthorized = (message = 'Session expired. Please log in again.') => {
  const err = new Error(message);
  err.statusCode = 401;
  return err;
};

const hashToken = (raw) => crypto.createHash('sha256').update(String(raw)).digest('hex');
const newRawToken = () => crypto.randomBytes(48).toString('hex');
const clip = (value, max) => (value ? String(value).slice(0, max) : null);

/**
 * Create a refresh-token row and return the raw token (shown to the client only once).
 */
const createRefreshRecord = async ({ userId, familyId, expiresAt, meta = {} }) => {
  const raw = newRawToken();
  const record = await prisma.refreshToken.create({
    data: {
      user_id: userId,
      token_hash: hashToken(raw),
      family_id: familyId,
      expires_at: expiresAt,
      user_agent: clip(meta.userAgent, 255),
      ip: clip(meta.ip, 64),
    },
  });
  return { raw, record };
};

/**
 * Start (or continue) a session: returns a short-lived access token + a refresh token.
 * remember=true -> REFRESH_TOKEN_DAYS (default 7), otherwise REFRESH_TOKEN_DAYS_SHORT (default 1).
 */
const issueSession = async (userId, options = {}) => {
  const { remember = true, meta = {}, familyId, expiresAt } = options;

  const user = await prisma.user.findUnique({
    where: { id: userId },
    include: { roles: true },
  });
  if (!user || !user.is_active) {
    throw unauthorized('User not found or inactive');
  }

  const roles = user.roles?.length > 0 ? user.roles.map((r) => r.role) : [user.role];
  const accessToken = generateToken({ id: user.id, roles });

  const days = remember ? REFRESH_TOKEN_DAYS : REFRESH_TOKEN_DAYS_SHORT;
  const refreshExpiresAt = expiresAt || new Date(Date.now() + days * DAY_MS);

  let raw = null;
  let record = null;
  try {
    ({ raw, record } = await createRefreshRecord({
      userId: user.id,
      familyId: familyId || crypto.randomBytes(16).toString('hex'),
      expiresAt: refreshExpiresAt,
      meta,
    }));
  } catch (err) {
    // Most likely the refresh_tokens migration has not been applied yet. Do not lock everyone
    // out: login still works with the short-lived access token (users just get no auto-refresh).
    console.error('[Session] Could not store refresh token:', err.message);
    if (familyId) throw err; // a refresh must not silently succeed without a new refresh token
  }

  return {
    userId: user.id,
    accessToken,
    refreshToken: raw,
    refreshExpiresAt,
    refreshRecordId: record ? record.id : null,
  };
};

const revokeFamily = (familyId) =>
  prisma.refreshToken.updateMany({
    where: { family_id: familyId, revoked_at: null },
    data: { revoked_at: new Date() },
  });

/**
 * Exchange a refresh token for a new access token + a new (rotated) refresh token.
 */
const refresh = async (rawToken, meta = {}) => {
  if (!rawToken || typeof rawToken !== 'string') {
    throw unauthorized();
  }

  const existing = await prisma.refreshToken.findUnique({
    where: { token_hash: hashToken(rawToken) },
  });
  if (!existing) throw unauthorized();

  const now = new Date();
  if (existing.expires_at <= now) throw unauthorized();

  let rotatedByUs = false;
  if (existing.revoked_at) {
    const withinGrace =
      existing.replaced_by_id && now.getTime() - existing.revoked_at.getTime() < REUSE_GRACE_MS;
    if (!withinGrace) {
      // Token was already used/revoked: assume it leaked and end the whole session family.
      await revokeFamily(existing.family_id);
      throw unauthorized();
    }
  } else {
    // Atomically claim the token so two parallel requests cannot both rotate it.
    const claimed = await prisma.refreshToken.updateMany({
      where: { id: existing.id, revoked_at: null },
      data: { revoked_at: now },
    });
    rotatedByUs = claimed.count === 1;
  }

  let session;
  try {
    session = await issueSession(existing.user_id, {
      meta,
      familyId: existing.family_id,
      expiresAt: existing.expires_at, // absolute lifetime: 7 days from the original login
    });
  } catch (err) {
    await revokeAllForUser(existing.user_id);
    throw err;
  }

  if (rotatedByUs && session.refreshRecordId) {
    await prisma.refreshToken.update({
      where: { id: existing.id },
      data: { replaced_by_id: session.refreshRecordId },
    });
  }

  return session;
};

/** Revoke one refresh token (logout on this device). */
const revokeToken = async (rawToken) => {
  if (!rawToken || typeof rawToken !== 'string') return;
  await prisma.refreshToken.updateMany({
    where: { token_hash: hashToken(rawToken), revoked_at: null },
    data: { revoked_at: new Date() },
  });
};

/** Revoke every session of a user, optionally keeping the one the caller is using. */
const revokeAllForUser = async (userId, exceptRawToken = null) => {
  const where = { user_id: parseInt(userId, 10), revoked_at: null };
  if (exceptRawToken && typeof exceptRawToken === 'string') {
    where.token_hash = { not: hashToken(exceptRawToken) };
  }
  await prisma.refreshToken.updateMany({ where, data: { revoked_at: new Date() } });
};

/** Housekeeping: delete tokens that expired more than a day ago. */
const cleanupExpired = async () => {
  const cutoff = new Date(Date.now() - DAY_MS);
  const result = await prisma.refreshToken.deleteMany({ where: { expires_at: { lt: cutoff } } });
  return result.count;
};

module.exports = {
  issueSession,
  refresh,
  revokeToken,
  revokeAllForUser,
  cleanupExpired,
};
