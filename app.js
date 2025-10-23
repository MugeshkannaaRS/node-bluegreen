const express = require('express');
const app = express();
const port = 3000;

app.get('/status', (req, res) => {
  res.json({ status: 'Blue-Green Deployment Active' });
});

app.listen(port, () => console.log(`App running on port ${port}`));
