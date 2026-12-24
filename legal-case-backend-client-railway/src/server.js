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

// Graceful shutdown on SIGTERM / SIGINT, and after a fatal error.
// After an uncaught exception / unhandled rejection the process state cannot be trusted, so we
// finish in-flight requests, close the DB and exit with code 1. Railway then restarts a clean process.
let shuttingDown = false;
const shutdown = (signal, exitCode = 0) => {
  if (shuttingDown) return;
  shuttingDown = true;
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
    process.exit(exitCode);
  });
};

process.on('unhandledRejection', (err) => {
  console.error('[Unhandled Rejection]', err?.stack || err);
  shutdown('unhandledRejection', 1);
});

process.on('uncaughtException', (err) => {
  console.error('[Uncaught Exception]', err?.stack || err);
  shutdown('uncaughtException', 1);
});

process.on('SIGTERM', () => shutdown('SIGTERM'));
process.on('SIGINT', () => shutdown('SIGINT'));
