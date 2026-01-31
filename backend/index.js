const express = require("express");
const cors = require("cors");
const { Pool } = require("pg");

const app = express();

app.use(cors());
app.use(express.json());


const pool = new Pool({
  host: "127.0.0.1",
  port: 5432,
  user: "ouvidoria",
  password: "ouvidoria123",
  database: "ouvidoria",
});

app.get("/", (req, res) => {
  res.json({ status: "Backend rodando 🚀" });
});

app.post("/register", async (req, res) => {
  try {
    const { id, description, subject, place } = req.body;

    if (!id) {
      return res.status(400).json({
        error: "ID é obrigatório",
      });
    }

    await pool.query(
      `INSERT INTO register (id, description, subject, place)
       VALUES ($1, $2, $3, $4)`,
      [
        id,
        description || null,
        subject || null,
        place || null,
      ]
    );

    res.status(201).json({ success: true });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Erro ao inserir registro" });
  }
});


app.get("/register", async (req, res) => {
  try {
    const result = await pool.query(
      "SELECT * FROM register ORDER BY id"
    );
    res.json(result.rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Erro ao buscar registros" });
  }
});


const PORT = 3000;
app.listen(PORT, () => {
  console.log(`🚀 Backend rodando em http://localhost:${PORT}`);
});
