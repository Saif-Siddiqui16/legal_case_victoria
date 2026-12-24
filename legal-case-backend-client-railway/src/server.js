const app = require('./app');
const http = require('http');
const prisma = require('./config/db');

const PORT = process.env.PORT || 5000;

const server = http.createServer(app);

// Start scheduled tasks safely
try {
  require('./modules/tasks/tasks.cron');
  require('./modules/calendar/calendar.cron');
  require('./modules/auth/session.cron');
} catch (cronErr) {
  console.error('[Cron Init Error]', cronErr);
}

server.listen(PORT, () => {
  console.log(`Server running in ${process.env.NODE_ENV} mode on port ${PORT}`);
});

server.on('error', (err) => {
  if (err.code === 'EADDRINUSE') {
    console.error(`Port ${PORT} is already in use. Retrying in 2 seconds...`);
    setTimeout(() => {
      server.close();
      server.listen(PORT);
    }, 2000);
  } else {
    console.error('Server error:', err);
    process.exit(1);
  }
});

// Handle unhandled promise rejections and uncaught exceptions
process.on('unhandledRejection', (err) => {
  console.error('[Unhandled Rejection]', err?.stack || err);
});

process.on('uncaughtException', (err) => {
  console.error('[Uncaught Exception]', err?.stack || err);
});

// Graceful shutdown on SIGTERM / SIGINT
const shutdown = (signal) => {
  console.log(`${signal} received. Shutting down gracefully...`);
  const forceExit = setTimeout(() => {
    console.error('Forced shutdown after timeout.');
    process.exit(1);
  }, 10000);
  forceExit.unref();

  server.close(async () => {
    try {
      await prisma.$disconnect();
    } catch (e) {
      console.error('Error disconnecting Prisma:', e);
    }
    process.exit(0);
  });
};

process.on('SIGTERM', () => shutdown('SIGTERM'));
process.on('SIGINT', () => shutdown('SIGINT'));
