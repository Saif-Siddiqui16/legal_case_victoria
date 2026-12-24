const express = require('express');
const router = express.Router();
const controller = require('./efiling.controller');
const { protect } = require('../../middlewares/auth.middleware');
const { authorize } = require('../../middlewares/role.middleware');

router.use(protect, authorize('admin', 'lawyer'));

router.post('/submit', controller.submitFiling);
router.get('/submissions', controller.getSubmissions);
router.get('/submissions/:id', controller.getSubmissionById);

module.exports = router;
