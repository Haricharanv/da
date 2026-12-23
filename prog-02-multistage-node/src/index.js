const express = require('express');
const app = express();

app.get('/', (req, res) => {
  res.send('Hello from multi-stage Docker! (MCA262IA - Program 2)\n');
});

app.listen(3000, '0.0.0.0', () => {
  console.log('Server running on port 3000');
});
