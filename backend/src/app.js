const express = require('express');
const cors = require('cors');
const { Pool } = require('pg');
const dbConfig = require('./modules/dbConfig');

const app = express();
const PORT = 3001;


// Middleware
app.use(cors());
app.use(express.json());


// Simple card search endpoint
app.get('/api/cards/search', async (req, res) => {
    const searchTerm = req.query.name;

    if (!searchTerm) {
        res.status(400).json({ error: 'Missing name parameter' });
        return;
    }

    const pool = new Pool(dbConfig.database);
    const client = await pool.connect();

    try {
        const query = `
            SELECT DISTINCT ON (card_json->>'name') scryfall_id, card_json
            FROM mtgapp.scryfall_card
            WHERE card_json->>'name' ILIKE $1
            ORDER BY card_json->>'name'
            LIMIT 20
        `;
        const result = await client.query(query, [`%${searchTerm}%`]);
        res.json(result.rows);
    } catch (error) {
        console.error('Error searching cards:', error);
        res.status(500).json({ error: 'Failed to search cards' });
    } finally {
        client.end();
    }
});


// get collections endpoint
app.get('/api/collections/', async (req, res) => {
    const pool = new Pool(dbConfig.database);
    const client = await pool.connect();

    try {
        const query = `
            SELECT
            *
            FROM
            brainstorm.collections
            ORDER BY
            collection_name
        `;
        const result = await client.query(query);
        res.json(result.rows);
    } catch (error) {
        console.error('Error retrieving collections:', error);
        res.status(500).json({ error: 'Failed to retrieve collections' });
    } finally {
        client.end();
    }
});


// post a collection endpoint
app.post('/api/collections/', async (req, res) => {
    const pool = new Pool(dbConfig.database);
    const client = await pool.connect();

    const { collection_name, collection_type, description } = req.body;

    try {
        const query = `
            INSERT INTO brainstorm.collections
            (
            collection_name
            ,collection_type
            ,description
            )
            VALUES
            (
            $1
            ,$2
            ,$3
            )
            RETURNING *
        `;
        const result = await client.query(query, [collection_name, collection_type , description]);
        res.json(result.rows);
    } catch (error) {
        console.error('Error posting collection:', error);
        res.status(500).json({ error: 'Failed to post collection' });
    } finally {
        client.end();
    }
});


// Health check
app.get('/', (req, res) => {
    res.json({ message: 'Brainstorm API is running' });
});


app.listen(PORT, () => {
    console.log(`Brainstorm API running on http://localhost:${PORT}`);
});
