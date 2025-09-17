require('dotenv').config();
const app = require('./app');
const connectDB = require('./config/db');

const PORT = process.env.PORT || 5000;
const MONGO_URL = process.env.MONGO_URL;

connectDB(MONGO_URL);

app.listen(PORT, "0.0.0.0", () => {
  console.log(`✅ Server running at ${PORT}`);
});
