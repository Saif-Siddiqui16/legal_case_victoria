const express = require('express');
const router = express.Router();
const controller = require('./settlement.controller');
const { protect } = require('../../middlewares/auth.middleware');
const { authorize } = require('../../middlewares/role.middleware');

// NOTE: this router is mounted at '/', so auth is applied per route (not router.use)
// to avoid intercepting unrelated /api/* requests.
const staffOnly = [protect, authorize('admin', 'lawyer')];


// Routes for matter-specific settlements
router.get('/matters/:matterId/settlement', ...staffOnly, controller.getSettlement);
router.post('/matters/:matterId/settlement', ...staffOnly, controller.createSettlement);

// Routes for individual settlement record actions
router.put('/settlement/:id', ...staffOnly, controller.updateSettlement);
router.delete('/settlement/:id', ...staffOnly, controller.deleteSettlement);

module.exports = router;
