const dotenv = require('dotenv');

dotenv.config();

const toInt = (value, fallback) => {
  const n = parseInt(value, 10);
  return Number.isFinite(n) && n > 0 ? n : fallback;
};

const NODE_ENV = process.env.NODE_ENV || 'development';

// Fail fast: without a signing secret every login/token check would fail at runtime in confusing ways.
if (!process.env.JWT_SECRET) {
  throw new Error('JWT_SECRET is not set. Add a long random value (32+ characters) to the environment before starting the server.');
}
if (process.env.JWT_SECRET.length < 32) {
  console.warn('[Security Warning] JWT_SECRET is shorter than 32 characters. Use a longer random value.');
}

module.exports = {
  PORT: process.env.PORT || 5000,
  NODE_ENV,
  DATABASE_URL: process.env.DATABASE_URL,
  JWT_SECRET: process.env.JWT_SECRET,
  // Short-lived access token. Falls back to the old JWT_EXPIRE only if the new name is unset.
  ACCESS_TOKEN_EXPIRE: process.env.ACCESS_TOKEN_EXPIRE || '15m',
  JWT_EXPIRE: process.env.JWT_EXPIRE || '24h',
  // Refresh token lifetime in days: "remember this device" vs a normal session.
  REFRESH_TOKEN_DAYS: toInt(process.env.REFRESH_TOKEN_DAYS, 7),
  REFRESH_TOKEN_DAYS_SHORT: toInt(process.env.REFRESH_TOKEN_DAYS_SHORT, 1),
  // 'body'  -> refresh token is returned in the JSON response (works across domains)
  // 'cookie'-> refresh token is an httpOnly cookie (best when API and site share a parent domain)
  REFRESH_TOKEN_TRANSPORT: (process.env.REFRESH_TOKEN_TRANSPORT || 'body').toLowerCase() === 'cookie' ? 'cookie' : 'body',
  // 'none' is needed when frontend and API are on different sites; use 'lax' on a shared domain.
  REFRESH_COOKIE_SAMESITE: (process.env.REFRESH_COOKIE_SAMESITE || (NODE_ENV === 'production' ? 'none' : 'lax')).toLowerCase(),
  CLIENT_URL: process.env.CLIENT_URL || 'http://localhost:3000',
};
