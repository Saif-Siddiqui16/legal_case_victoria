const express = require('express');
const router = express.Router();
const folderController = require('./folders.controller');
const { protect } = require('../../middlewares/auth.middleware');
const { authorize } = require('../../middlewares/role.middleware');

const staff = authorize('admin', 'lawyer');

router.get('/', protect, staff, folderController.getFolders);
router.post('/', protect, staff, folderController.createFolder);

module.exports = router;
