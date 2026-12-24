const cron = require('node-cron');
const sessionService = require('./session.service');

// Every day at 03:30 server time: delete refresh tokens that expired over a day ago.
cron.schedule('30 3 * * *', async () => {
  try {
    const removed = await sessionService.cleanupExpired();
    if (removed > 0) {
      console.log(`[Session Cron] Removed ${removed} expired refresh tokens`);
    }
  } catch (err) {
    // Table may not exist until the migration has been applied; never crash the server.
    console.error('[Session Cron Error]', err.message);
  }
});
