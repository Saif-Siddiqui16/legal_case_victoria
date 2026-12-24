const express = require('express');
const router = express.Router();
const expensesController = require('./expenses.controller');
const { protect } = require('../../middlewares/auth.middleware');
const { authorize } = require('../../middlewares/role.middleware');

router.use(protect);
router.use(authorize('admin', 'lawyer')); // staff only

router.get('/', expensesController.getAll);
router.post('/', expensesController.create);
router.delete('/:id', expensesController.deleteExpense);

module.exports = router;
