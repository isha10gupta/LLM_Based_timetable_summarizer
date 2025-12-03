const mysql = require("mysql2");

const db = mysql.createPool({
    host: "localhost",
    user: "root",
    password: "database",
    database: "timetable_db_batch1"
});

module.exports = db;
