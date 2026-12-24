const authService = require('./auth.service');
const { sendResponse } = require('../../utils/response');
const {
  NODE_ENV,
  REFRESH_TOKEN_TRANSPORT,
  REFRESH_COOKIE_SAMESITE,
} = require('../../config/env');

const REFRESH_COOKIE = 'refresh_token';
const REFRESH_COOKIE_PATH = '/api/auth';

const getMeta = (req) => ({
  ip: req.ip,
  userAgent: req.headers['user-agent'],
});

// Refresh token can come from the JSON body (default) or the httpOnly cookie.
const getRefreshToken = (req) =>
  (req.body && req.body.refresh_token) || (req.cookies && req.cookies[REFRESH_COOKIE]) || null;

const cookieOptions = () => ({
  httpOnly: true,
  secure: NODE_ENV === 'production' || REFRESH_COOKIE_SAMESITE === 'none',
  sameSite: REFRESH_COOKIE_SAMESITE,
  path: REFRESH_COOKIE_PATH,
});

/**
 * Build the login-style response. Depending on REFRESH_TOKEN_TRANSPORT the refresh token is
 * either set as an httpOnly cookie or returned in the body as `refresh_token`.
 */
const sessionPayload = (res, data) => {
  const { refreshToken, refreshExpiresAt, ...rest } = data;
  if (!refreshToken) return rest;

  if (REFRESH_TOKEN_TRANSPORT === 'cookie') {
    res.cookie(REFRESH_COOKIE, refreshToken, {
      ...cookieOptions(),
      expires: refreshExpiresAt,
    });
    return { ...rest, refresh_expires_at: refreshExpiresAt };
  }
  return { ...rest, refresh_token: refreshToken, refresh_expires_at: refreshExpiresAt };
};

const login = async (req, res, next) => {
  try {
    const data = await authService.login(req.body, getMeta(req));
    res.status(200).json(sendResponse(true, 'Login successful', sessionPayload(res, data)));
  } catch (err) {
    next(err);
  }
};

const register = async (req, res, next) => {
  try {
    const data = await authService.register(req.body, getMeta(req));
    res.status(201).json(sendResponse(true, 'Registration successful', sessionPayload(res, data)));
  } catch (err) {
    next(err);
  }
};

const refresh = async (req, res, next) => {
  try {
    const data = await authService.refreshSession(getRefreshToken(req), getMeta(req));
    res.status(200).json(sendResponse(true, 'Session refreshed', sessionPayload(res, data)));
  } catch (err) {
    if (err.statusCode === 401) {
      res.clearCookie(REFRESH_COOKIE, cookieOptions());
    }
    next(err);
  }
};

const getMe = async (req, res, next) => {
  try {
    res.status(200).json(sendResponse(true, 'User data fetched', req.user));
  } catch (err) {
    next(err);
  }
};

const logout = async (req, res, next) => {
  try {
    await authService.logout(getRefreshToken(req));
    res.clearCookie(REFRESH_COOKIE, cookieOptions());
    res.cookie('token', 'none', {
      expires: new Date(Date.now() + 10 * 1000),
      httpOnly: true,
    });
    res.status(200).json(sendResponse(true, 'User logged out'));
  } catch (err) {
    next(err);
  }
};

const logoutAll = async (req, res, next) => {
  try {
    await authService.logoutAll(req.user.id);
    res.clearCookie(REFRESH_COOKIE, cookieOptions());
    res.status(200).json(sendResponse(true, 'Logged out from all devices'));
  } catch (err) {
    next(err);
  }
};

const changePassword = async (req, res, next) => {
  try {
    const { currentPassword, newPassword } = req.body;
    const userId = req.user.id;

    const data = await authService.changePassword(
      userId,
      currentPassword,
      newPassword,
      getRefreshToken(req)
    );
    res.status(200).json(sendResponse(true, data.message));
  } catch (err) {
    next(err);
  }
};

const updateSignature = async (req, res, next) => {
  try {
    const { signature } = req.body;
    const userId = req.user.id;
    const data = await authService.updateSignature(userId, signature);
    res.status(200).json(sendResponse(true, 'Signature updated successfully', data));
  } catch (err) {
    next(err);
  }
};

const verifyInvite = async (req, res, next) => {
  try {
    const { token } = req.body;
    const data = await authService.verifyInvite(token, getMeta(req));
    res.status(200).json(sendResponse(true, 'Portal invite verified successfully', sessionPayload(res, data)));
  } catch (err) {
    next(err);
  }
};

const requestMagicLink = async (req, res, next) => {
  try {
    const { email } = req.body;
    const data = await authService.requestMagicLink(email);
    res.status(200).json(sendResponse(true, data.message, data));
  } catch (err) {
    next(err);
  }
};

const verifyMagicLink = async (req, res, next) => {
  try {
    const { token } = req.body;
    const data = await authService.verifyMagicLink(token, getMeta(req));
    res.status(200).json(sendResponse(true, 'Login successful', sessionPayload(res, data)));
  } catch (err) {
    next(err);
  }
};

module.exports = {
  login,
  register,
  refresh,
  getMe,
  logout,
  logoutAll,
  changePassword,
  updateSignature,
  verifyInvite,
  requestMagicLink,
  verifyMagicLink,
};
