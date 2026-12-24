const express = require('express');
const router = express.Router();
const controller = require('./relationships.controller');
const { protect } = require('../../middlewares/auth.middleware');
const { authorize } = require('../../middlewares/role.middleware');

// NOTE: this router is mounted at '/', so auth is applied per route (not router.use)
// to avoid intercepting unrelated /api/* requests.
const staffOnly = [protect, authorize('admin', 'lawyer')];


// Routes for matter-specific relationships
router.get('/matters/:matterId/relationships', ...staffOnly, controller.getMatterRelationships);
router.post('/matters/:matterId/relationships', ...staffOnly, controller.createRelationship);

// Routes for individual relationship actions
router.put('/relationships/:id', ...staffOnly, controller.updateRelationship);
router.delete('/relationships/:id', ...staffOnly, controller.deleteRelationship);

module.exports = router;
