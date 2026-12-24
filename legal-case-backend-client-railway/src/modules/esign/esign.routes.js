const express = require('express');
const router = express.Router();
const controller = require('./esign.controller');
const { protect } = require('../../middlewares/auth.middleware');
const { authorize } = require('../../middlewares/role.middleware');

// Public endpoints (secured via unguessable token / webhook signature verification)
router.post('/requests/sign/:token', controller.signByToken);
router.post('/webhook', controller.handleWebhook);
router.post('/webhook/:provider', controller.handleWebhook);

// Protected internal firm endpoints
router.use(protect, authorize('admin', 'lawyer'));

router.post('/requests', controller.createRequest);
router.get('/requests', controller.getRequests);
router.get('/requests/:id', controller.getRequestById);
router.post('/requests/:id/sign', controller.signNative);

module.exports = router;
