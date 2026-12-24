const { verifyToken } = require('../utils/jwt');
const { sendResponse } = require('../utils/response');
const prisma = require('../config/db');

const ROLE_PRIORITY = ['admin', 'lawyer', 'client'];

const protect = async (req, res, next) => {
  let token;

  if (
    req.headers.authorization &&
    req.headers.authorization.startsWith('Bearer')
  ) {
    token = req.headers.authorization.split(' ')[1];
  } else if (req.cookies && req.cookies.token) {
    token = req.cookies.token;
  }
  // Tokens in the URL (?token=) are intentionally NOT accepted: they leak into logs and history.

  if (!token) {
    return res.status(401).json(sendResponse(false, 'Not authorized to access this route'));
  }

  try {
    const decoded = verifyToken(token);
    
    if (!decoded) {
      return res.status(401).json(sendResponse(false, 'Not authorized to access this route'));
    }

    req.user = await prisma.user.findUnique({
      where: { id: decoded.id },
      select: {
        id: true,
        full_name: true,
        email: true,
        role: true,
        is_active: true,
        roles: true
      }
    });

    if (!req.user || !req.user.is_active) {
      return res.status(401).json(sendResponse(false, 'User not found or inactive'));
    }

    // Attach mapped roles or fallback
    req.user.roles = req.user.roles?.length > 0 ? req.user.roles.map(r => r.role) : [req.user.role];

    // Single source of truth for permissions: the `roles` list. Services read `req.user.role`,
    // so set it to the highest-privilege role the user actually holds (admin > lawyer > client).
    // This keeps authorize() (uses roles) and every `user.role === ...` check in agreement.
    const effectiveRole = ROLE_PRIORITY.find((r) => req.user.roles.includes(r));
    if (effectiveRole) req.user.role = effectiveRole;

    next();
  } catch (err) {
    console.error('Authentication middleware error:', err);
    return res.status(500).json(sendResponse(false, 'Internal server error during authentication'));
  }
};

module.exports = { protect };
