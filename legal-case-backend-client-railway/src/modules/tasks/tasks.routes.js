const express = require('express');
const router = express.Router();
const controller = require('./tasks.controller');
const { protect } = require('../../middlewares/auth.middleware');
const { authorize } = require('../../middlewares/role.middleware');

const staff = authorize('admin', 'lawyer');

// NOTE: mounted at '/', so auth is applied per route (not router.use) to avoid
// intercepting unrelated /api/* requests (e.g. public e-sign endpoints).

// Routes for tasks
router.get('/tasks', protect, controller.getAllTasks);
router.post('/tasks', protect, staff, controller.createTask);

// Routes for matter-specific tasks
router.get('/matters/:matterId/tasks', protect, controller.getMatterTasks);
router.post('/matters/:matterId/tasks', protect, staff, controller.createTask);

// Routes for individual task actions
router.put('/tasks/:id', protect, staff, controller.updateTask);
router.put('/tasks/:id/complete', protect, controller.completeTask);
router.post('/tasks/:id/complete', protect, controller.completeTask);
router.delete('/tasks/:id', protect, staff, controller.deleteTask);

module.exports = router;
