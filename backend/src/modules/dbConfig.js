const dotenv = require('dotenv').config();

const config = {
    database: {
        user: process.env.DB_USER,
        password: process.env.DB_PW,
        host: process.env.DB_HOST,
        port: process.env.DB_PORT,
        database: process.env.DB_SCHEMA
    }
};

module.exports = config;
