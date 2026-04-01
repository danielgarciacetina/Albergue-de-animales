const express = require('express');
const { Pool } = require('pg');

const app = express();
app.use(express.json());

// conexión a PostgreSQL
const pool = new Pool({
  user: 'postgres',
  host: 'localhost',
  database: 'Albergue_bd',
  password: 'I2feasF',
  port: 5432,
});

// endpoint
app.get('/adopciones', async (req, res) => {
  try {
    const result = await pool.query(`
      SELECT 
        u.nombre AS usuario,
        m.nombre AS mascota,
        a.estado
      FROM adopcion a
      JOIN usuario u ON a.usuario_id = u.id
      JOIN mascota m ON a.mascota_id = m.id;
    `);

    res.json(result.rows);
  } catch (error) {
    console.error(error);
    res.status(500).send('Error en el servidor');
  }
});

// servidor
app.listen(3000, () => {
  console.log('Servidor corriendo en http://localhost:3000');
});

app.get('/mascotas', async (req, res) => {
  try {
    const result = await pool.query('SELECT * FROM mascota');
    res.json(result.rows);
  } catch (error) {
    console.error(error);
    res.status(500).send('Error en el servidor');
  }
});

app.post('/usuarios', async (req, res) => {
  try {
    const { nombre, email, password, rol_id } = req.body;

    const result = await pool.query(
      `INSERT INTO usuario (nombre, email, password, rol_id)
       VALUES ($1, $2, $3, $4)
       RETURNING *`,
      [nombre, email, password, rol_id]
    );

    res.json(result.rows[0]);
  } catch (error) {
    console.error(error);
    res.status(500).send('Error en el servidor');
  }
});