const express = require('express');
const router = express.Router();
const calendarController = require('./calendar.controller');
const { protect } = require('../../middlewares/auth.middleware');
const { authorize } = require('../../middlewares/role.middleware');

const staff = authorize('admin', 'lawyer');

router.get('/', protect, staff, calendarController.getEvents);
router.post('/', protect, staff, calendarController.addEvent);
router.put('/:id/acknowledge', protect, staff, calendarController.acknowledgeEvent);

router.get('/categories', protect, staff, calendarController.getCategories);
router.post('/categories', protect, staff, calendarController.createCategory);
router.put('/categories/:id', protect, staff, calendarController.updateCategory);
router.delete('/categories/:id', protect, staff, calendarController.deleteCategory);

router.get('/outlook/connect', protect, staff, calendarController.connectOutlook);
router.get('/outlook/callback', calendarController.callbackOutlook);
router.post('/outlook/disconnect', protect, staff, calendarController.disconnectOutlook);
router.get('/outlook/status', protect, staff, calendarController.getStatusOutlook);

router.get('/feed.ics', calendarController.getIcsFeed);
router.get('/titan/status', protect, staff, calendarController.getTitanCalendarStatus);
router.get('/titan/verify', protect, staff, calendarController.verifyTitanCalDav);
router.post('/titan/sync', protect, staff, calendarController.syncTitanCalendar);

router.put('/:id', protect, staff, calendarController.updateEvent);
router.delete('/:id', protect, staff, calendarController.deleteEvent);


module.exports = router;
