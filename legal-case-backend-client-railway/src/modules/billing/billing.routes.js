const express = require('express');
const router = express.Router();
const controller = require('./billing.controller');
const { protect } = require('../../middlewares/auth.middleware');
const { authorize } = require('../../middlewares/role.middleware');

const staff = authorize('admin', 'lawyer');

router.use(protect);

router.get('/', controller.getAll);

// Trust Account Routes
router.get('/trust-accounts', staff, controller.getTrustAccounts);
router.post('/trust-accounts/deposit', staff, controller.depositTrust);
router.post('/trust-accounts/apply', staff, controller.applyTrustToInvoice);
router.get('/trust-accounts/:id/transactions', staff, controller.getTrustTransactions);

// Billing Rollups & Rate Cards
router.get('/rate-card/immigration', staff, controller.getRateCard);
router.get('/rollups', staff, controller.getRollups);

// Invoice Routes
router.get('/:id/pdf', controller.downloadPdf);
router.get('/:id', controller.getById);
router.post('/', staff, controller.create);
router.post('/:id/pay', controller.pay);
router.post('/:id/send', staff, controller.sendInvoice);
router.put('/:id', staff, controller.update);
router.delete('/:id', staff, controller.remove);

module.exports = router;