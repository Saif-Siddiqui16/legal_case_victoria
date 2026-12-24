const MIN_LENGTH = 8;
const MAX_LENGTH = 72; // bcrypt only uses the first 72 bytes

const COMMON_PASSWORDS = new Set([
  'password', 'password1', 'password123', '12345678', '123456789', '1234567890',
  'qwertyui', 'qwerty123', 'iloveyou', 'admin123', 'welcome1', 'letmein1',
]);

/**
 * Returns an error message if the password is too weak, otherwise null.
 * Rules: 8-72 characters, at least one letter and one number, not a very common password.
 * Used whenever a password is SET (register, change, admin reset, create user).
 * Existing passwords keep working at login; they are only checked when they are changed.
 */
const getPasswordError = (password) => {
  if (typeof password !== 'string' || password.length === 0) {
    return 'Password is required';
  }
  if (password.length < MIN_LENGTH) {
    return `Password must be at least ${MIN_LENGTH} characters long`;
  }
  if (password.length > MAX_LENGTH) {
    return `Password must be at most ${MAX_LENGTH} characters long`;
  }
  if (!/[A-Za-z]/.test(password) || !/[0-9]/.test(password)) {
    return 'Password must contain at least one letter and one number';
  }
  if (COMMON_PASSWORDS.has(password.toLowerCase())) {
    return 'This password is too common. Please choose a different one';
  }
  return null;
};

/** Throws a 400 error (handled by the error middleware) if the password is too weak. */
const assertStrongPassword = (password) => {
  const message = getPasswordError(password);
  if (message) {
    const err = new Error(message);
    err.statusCode = 400;
    throw err;
  }
};

module.exports = { getPasswordError, assertStrongPassword, MIN_LENGTH };
