const express = require('express');
const router = express.Router();
const authController = require('./auth.controller');
const { validate } = require('../../middlewares/validate.middleware');
const { authSchema } = require('./auth.schema');
const { protect } = require('../../middlewares/auth.middleware');
const { authorize } = require('../../middlewares/role.middleware');
const { rateLimit } = require('../../middlewares/rateLimit.middleware');

// 20 login attempts / 15 min / IP; refresh is called automatically so it gets more room.
const loginLimiter = rateLimit({ windowMs: 15 * 60 * 1000, max: 20, message: 'Too many login attempts. Please try again in a few minutes.' });
const refreshLimiter = rateLimit({ windowMs: 15 * 60 * 1000, max: 120 });
const magicLinkLimiter = rateLimit({ windowMs: 15 * 60 * 1000, max: 10, message: 'Too many requests. Please try again in a few minutes.' });

router.post('/login', loginLimiter, validate(authSchema.login), authController.login);
// Creating accounts is admin-only (it used to be public, so anyone could register as admin).
router.post('/register', protect, authorize('admin'), validate(authSchema.register), authController.register);
router.post('/refresh', refreshLimiter, authController.refresh);
router.post('/request-magic-link', magicLinkLimiter, authController.requestMagicLink);
router.post('/verify-magic-link', loginLimiter, authController.verifyMagicLink);
router.post('/verify-invite', loginLimiter, authController.verifyInvite);

router.get('/me', protect, authController.getMe);
router.patch('/change-password', protect, authController.changePassword);
router.put('/signature', protect, authController.updateSignature);
router.post('/logout', authController.logout);
router.post('/logout-all', protect, authController.logoutAll);

module.exports = router;
