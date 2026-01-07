import pg from 'pg';


const { Pool } = pg;

const isProduction = process.env.NODE_ENV === 'production';

const connectionString = process.env.POSTGRES_URL;

const pool = new Pool({
  connectionString: isProduction ? connectionString + "?sslmode=require" : connectionString,
  ssl: isProduction ? { rejectUnauthorized: false } : false
});

pool.connect((err) => {
  if (err) throw err;
  console.log("Connect to PostgreSQL successfully!");
});

export default pool;

