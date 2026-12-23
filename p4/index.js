const express = require('express');
const app = express();

app.get('/', (req, res) => {
  res.send('Hello from Git + Docker Integration! (MCA262IA - Program 4)\n');
});

app.listen(3000, '0.0.0.0', () => {
  console.log('Server running on port 3000');
});
