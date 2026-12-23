// Simple unit verification for Program 6 Node service
const app = require('./server');

if (!app) {
  console.error("Test failed: Server application object could not be loaded.");
  process.exit(1);
}

console.log("✓ Syntax & Module Integrity Check Passed");
console.log("✓ Program 6 server module successfully initialized");
process.exit(0);

