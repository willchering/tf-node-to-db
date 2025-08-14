const express = require("express");
const { Pool } = require("pg");

const app = express();
const PORT = 3000;

app.use(express.json());

const pool = new Pool({
  host: process.env.PGHOST || "localhost",
  user: process.env.PGUSER || "myuser",
  password: process.env.PGPASSWORD || "mypass",
  database: process.env.PGDATABASE || "mydb",
  port: parseInt(process.env.PGPORT) || 5432
});

app.get("/users", async (req, res) => {
  try {
    const result = await pool.query("SELECT * FROM users");
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.listen(PORT, () => {
  console.log(`Server running at http://localhost:${PORT}`);
});
