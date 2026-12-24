const express = require('express');
const router = express.Router();
const controller = require('./communications.controller');
const { protect } = require('../../middlewares/auth.middleware');
const { authorize } = require('../../middlewares/role.middleware');

const staff = authorize('admin', 'lawyer');

// NOTE: mounted at '/', so auth is applied per route (not router.use) to avoid
// intercepting unrelated /api/* requests (e.g. public e-sign endpoints).

// Routes for general & matter-specific communications
router.get('/communications', protect, controller.getAllCommunications);
router.post('/communications', protect, controller.createCommunication);
router.get('/matters/:matterId/communications', protect, controller.getMatterCommunications);
router.post('/matters/:matterId/communications', protect, controller.createCommunication);

// Mark read routes
router.patch('/communications/matter/:matterId/read', protect, controller.markMatterRead);
router.post('/communications/matter/:matterId/read', protect, controller.markMatterRead);
router.patch('/matters/:matterId/communications/read', protect, controller.markMatterRead);
router.patch('/communications/:id/read', protect, controller.markRead);

// Routes for replies and threads
router.post('/communications/reply', protect, controller.reply);
router.get('/communications/thread/:id', protect, controller.getThread);

// Routes for individual communication record actions
router.get('/communications/:id', protect, controller.getCommunicationById);
router.put('/communications/:id', protect, staff, controller.updateCommunication);
router.delete('/communications/:id', protect, staff, controller.deleteCommunication);

module.exports = router;