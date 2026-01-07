import pg from 'pg';
import fs from 'fs';
import path from 'path';
import 'dotenv/config';

const { Client } = pg;

async function initDatabase() {
    const targetDbName = 'inovaif';

    // 1. Connect to default 'postgres' database to create the new DB
    // Replace the database name in the connection string with 'postgres'
    const connectionString = process.env.POSTGRES_URL;
    const postgresUrl = connectionString.replace(/\/[^/]+$/, '/postgres');

    console.log(`Connecting to maintenance database: ${postgresUrl}`);

    const client = new Client({
        connectionString: postgresUrl,
    });

    try {
        await client.connect();

        // Check if database exists
        const res = await client.query(`SELECT 1 FROM pg_database WHERE datname = '${targetDbName}'`);
        if (res.rowCount === 0) {
            console.log(`Database '${targetDbName}' does not exist. Creating...`);
            await client.query(`CREATE DATABASE "${targetDbName}"`);
            console.log(`Database '${targetDbName}' created successfully.`);
        } else {
            console.log(`Database '${targetDbName}' already exists.`);
        }
    } catch (err) {
        console.error('Error checking/creating database:', err);
        process.exit(1);
    } finally {
        await client.end();
    }

    // 2. Connect to the target 'inovaif' database to run the schema script
    console.log(`Connecting to target database: ${connectionString}`);
    const targetClient = new Client({
        connectionString: connectionString,
    });

    try {
        await targetClient.connect();

        const sqlPath = path.resolve('database_setup.sql');
        const sql = fs.readFileSync(sqlPath, 'utf8');

        console.log('Running database_setup.sql...');
        await targetClient.query(sql);
        console.log('Schema created successfully.');

    } catch (err) {
        console.error('Error running schema script:', err);
        process.exit(1);
    } finally {
        await targetClient.end();
    }
}

initDatabase();
