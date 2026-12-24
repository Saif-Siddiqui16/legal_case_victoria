const express = require('express');
const router = express.Router();
const controller = require('./clients.controller');
const { protect } = require('../../middlewares/auth.middleware');
const { authorize } = require('../../middlewares/role.middleware');

const staff = authorize('admin', 'lawyer');

router.use(protect);

router.get('/', controller.getAll);
router.get('/:id', controller.getById);
router.post('/', staff, controller.create);
router.post('/merge', staff, controller.merge);
router.post('/:id/invite', staff, controller.sendPortalInvite);
router.put('/:id', controller.update);
router.delete('/:id', staff, controller.remove);

module.exports = router;