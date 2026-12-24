const { sendResponse } = require('../utils/response');

/**
 * Tiny in-memory rate limiter (no extra dependency).
 * Counts requests per IP inside a fixed window. State resets when the server restarts,
 * and is per-instance, which is fine for a single Railway service.
 */
const rateLimit = ({ windowMs, max, message = 'Too many attempts. Please try again later.' }) => {
  const hits = new Map();

  // Drop expired entries so the map cannot grow forever.
  const sweeper = setInterval(() => {
    const now = Date.now();
    for (const [key, entry] of hits) {
      if (entry.resetAt <= now) hits.delete(key);
    }
  }, Math.max(windowMs, 60 * 1000));
  sweeper.unref();

  return (req, res, next) => {
    const key = req.ip || req.socket?.remoteAddress || 'unknown';
    const now = Date.now();
    let entry = hits.get(key);

    if (!entry || entry.resetAt <= now) {
      entry = { count: 0, resetAt: now + windowMs };
      hits.set(key, entry);
    }

    entry.count += 1;
    if (entry.count > max) {
      res.set('Retry-After', String(Math.ceil((entry.resetAt - now) / 1000)));
      return res.status(429).json(sendResponse(false, message));
    }
    next();
  };
};

module.exports = { rateLimit };
