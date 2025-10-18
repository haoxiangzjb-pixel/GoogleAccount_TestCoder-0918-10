const express = require('express');
const app = express();
const port = 3000;

// Simple middleware to log requests
app.use((req, res, next) => {
  console.log(`${new Date().toISOString()} - ${req.method} ${req.path}`);
  next();
});

// Define a simple route
app.get('/', (req, res) => {
  res.send('Hello World! Express server is running on port 3000.');
});

// Define another route for testing
app.get('/test', (req, res) => {
  res.json({ message: 'This is a test endpoint', timestamp: new Date() });
});

// Start the server
app.listen(port, () => {
  console.log(`Express server is listening at http://localhost:${port}`);
});