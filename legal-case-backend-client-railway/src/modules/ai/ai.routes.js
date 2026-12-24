const express = require('express');
const router = express.Router();
const controller = require('./ai.controller');
const { protect } = require('../../middlewares/auth.middleware');
const { authorize } = require('../../middlewares/role.middleware');

router.use(protect);
router.use(authorize('admin', 'lawyer')); // staff only

router.get('/status', controller.getStatus);
router.post('/chat', controller.chat);
router.get('/context/:matterId', controller.getMatterContext);

module.exports = router;
