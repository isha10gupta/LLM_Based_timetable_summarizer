// =========================================================
// server.js — FINAL VERSION (FIXED SECTION DETECTION)
// =========================================================

const express = require("express");
const cors = require("cors");
const db = require("./db");
const axios = require("axios");

const app = express();
app.use(cors());
app.use(express.json());

const MODEL_API_BASE = "http://127.0.0.1:5000";
const LLM_TIMEOUT = 60000;

// ---------------------------------------------------------
// Normalize time HH:MM -> HH:MM:00
// ---------------------------------------------------------
function normalizeTime(t) {
    if (!t) return "";
    t = String(t).trim();
    if (/^\d{2}:\d{2}:\d{2}$/.test(t)) return t;
    if (/^\d{1,2}:\d{2}$/.test(t)) {
        const [h, m] = t.split(":");
        return `${h.padStart(2, "0")}:${m}:00`;
    }
    return "";
}

// ---------------------------------------------------------
// Clean JSON returned by LLM
// ---------------------------------------------------------
function cleanJSON(txt) {
    if (!txt) return "";
    txt = txt.replace(/```json/gi, "").replace(/```/g, "").trim();
    const s = txt.indexOf("{");
    const e = txt.lastIndexOf("}");
    if (s !== -1 && e !== -1) return txt.substring(s, e + 1);
    return txt;
}

// ---------------------------------------------------------
// Extract SECTION LETTER (A/B/C/D)
// ---------------------------------------------------------
function extractSectionName(str) {
    if (!str) return "";
    const m = String(str).toUpperCase().trim().match(/([1-8])([A-D])/);
    return m ? m[2] : "";
}

// ---------------------------------------------------------
// Extract SEMESTER NUMBER from 7A, 5B, 3C
// ---------------------------------------------------------
function extractSemesterNumber(str) {
    if (!str) return "";
    const m = String(str).toUpperCase().trim().match(/([1-8])([A-D])/);
    return m ? Number(m[1]) : null;
}

// ---------------------------------------------------------
// Call LLM
// ---------------------------------------------------------
async function callLLM(prompt) {
    try {
        try {
            const r1 = await axios.post(
                `${MODEL_API_BASE}/api/generate`,
                { prompt, model: "gemma3:1b", stream: false },
                { timeout: LLM_TIMEOUT }
            );
            if (r1.data) return r1.data.response;
        } catch {}

        const r2 = await axios.post(`${MODEL_API_BASE}/ask`, { prompt }, { timeout: LLM_TIMEOUT });
        if (r2.data) return r2.data.response;
    } catch (e) {
        console.error("LLM ERROR:", e.message);
    }
    return "";
}

// ---------------------------------------------------------
// Intent Parser
// ---------------------------------------------------------
async function extractJSON(question) {
    const q = String(question).trim().toLowerCase();

    if (q.includes("busy") || q.includes("free") || q.includes("have class") || q.includes("class at")) {

        const tm = question.match(/(\d{1,2}:\d{2})/);
        const time = tm ? tm[1] : "";

        const days = ["monday", "tuesday", "wednesday", "thursday", "friday", "saturday"];
        let day = "";
        for (let d of days)
            if (q.includes(d)) day = d.charAt(0).toUpperCase() + d.slice(1);

        // ---------- NEW: DETECT 7A, 5B, 3C etc. ----------
        const sectionPattern = /\b([1-8][A-D])\b/i;
        const sp = question.match(sectionPattern);

        if (sp) {
            return JSON.stringify({
                intent: "section_time",
                faculty: "",
                section: sp[1],
                day,
                time
            });
        }

        // ---------- OLD: "section 3A" ----------
        if (q.includes("section")) {
            const sm = question.match(/section\s+([0-9]*[A-D])/i);
            return JSON.stringify({
                intent: "section_time",
                faculty: "",
                section: sm ? sm[1] : "",
                day,
                time
            });
        }

        // ---------- Faculty detection ----------
        const fac = question.match(/(?:is|does)\s+(.+?)\s+(?:busy|free|have class)/i);
        return JSON.stringify({
            intent: "faculty_free",
            faculty: fac ? fac[1].trim() : "",
            section: "",
            day,
            time
        });
    }

    // fallback LLM JSON
    const prompt = `
Return ONLY JSON:
{
 "intent":"",
 "faculty":"",
 "section":"",
 "day":"",
 "time":""
}
Question: "${question}"
`;
    return cleanJSON(await callLLM(prompt));
}

// ---------------------------------------------------------
// Faculty Resolver
// ---------------------------------------------------------
async function resolveFaculty(name) {
    name = String(name).trim();

    return new Promise(resolve => {
        db.query(`SELECT id,name FROM faculty WHERE name=? LIMIT 1`, [name], (e1, r1) => {
            if (r1?.length) return resolve(r1[0]);

            db.query(`SELECT id,name FROM faculty WHERE short_code=? LIMIT 1`, [name.toUpperCase()], (e2, r2) => {
                if (r2?.length) return resolve(r2[0]);

                db.query(
                    `SELECT id,name FROM faculty WHERE name LIKE CONCAT('%', ?, '%') LIMIT 1`,
                    [name],
                    (e3, r3) => resolve(r3?.[0] || null)
                );
            });
        });
    });
}

// ---------------------------------------------------------
// Section Resolver
// ---------------------------------------------------------
async function resolveSection(sec) {
    const letter = extractSectionName(sec);
    const semNum = extractSemesterNumber(sec);

    return new Promise(resolve => {
        db.query(
            `
            SELECT s.id, s.section_name, s.semester_id, sem.name AS semester_name
            FROM sections s
            LEFT JOIN semesters sem ON sem.id = s.semester_id
            WHERE s.section_name = ?
              AND sem.name LIKE ?
            LIMIT 1
            `,
            [letter, `${semNum}%`],
            (err, rows) => resolve(rows?.[0] || null)
        );
    });
}

// ---------------------------------------------------------
// MAIN ENDPOINT
// ---------------------------------------------------------
app.post("/ask", async (req, res) => {
    const raw = await extractJSON(req.body.question || "");

    let parsed;
    try {
        parsed = JSON.parse(raw);
    } catch {
        return res.json({ answer: "I did not understand the question." });
    }

    const { intent, faculty, section, day, time } = parsed;

    // ============================================================
    // FACULTY FREE/BUSY
    // ============================================================
    if (intent === "faculty_free") {
        if (!faculty) return res.json({ answer: "Please mention the faculty name." });

        const fac = await resolveFaculty(faculty);
        if (!fac) return res.json({ answer: `No faculty found matching "${faculty}".` });

        const tNorm = normalizeTime(time);

        const sql = `
            SELECT 
                t.*, c.course_name, s.section_name, r.room_name, sem.name AS semester_name
            FROM timetable t
            LEFT JOIN courses c ON c.id = t.course_id
            LEFT JOIN sections s ON s.id = t.section_id
            LEFT JOIN rooms r ON r.id = t.room_id
            LEFT JOIN semesters sem ON sem.id = s.semester_id
            WHERE t.faculty_id = ?
              AND t.day = ?
              AND ? BETWEEN t.start_time AND t.end_time
            LIMIT 1
        `;

        db.query(sql, [fac.id, day, tNorm], (err, rows) => {
            if (rows?.length) {
                const r = rows[0];
                return res.json({
                    answer: `${fac.name} is BUSY on ${day} at ${tNorm} (${r.course_name} — section ${r.section_name} in ${r.room_name}, ${r.semester_name}).`
                });
            }
            return res.json({ answer: `${fac.name} is FREE on ${day} at ${tNorm}.` });
        });

        return;
    }

    // ============================================================
    // SECTION FREE/BUSY
    // ============================================================
// ============================================================
// SECTION — DOES IT HAVE CLASS?  (UPDATED FORMAT)
// ============================================================
if (intent === "section_time") {
    if (!section) return res.json({ answer: "Please specify the section." });
    if (!day) return res.json({ answer: "Please specify the day." });
    if (!time) return res.json({ answer: "Please specify the time." });

    const secObj = await resolveSection(section);
    if (!secObj) return res.json({ answer: `No section found matching "${section}".` });

    const tNorm = normalizeTime(time);

    const sql = `
        SELECT 
            t.*, 
            c.course_name,
            f.name AS faculty_name,
            r.room_name,
            sem.name AS semester_name
        FROM timetable t
        LEFT JOIN courses c ON c.id = t.course_id
        LEFT JOIN faculty f ON f.id = t.faculty_id
        LEFT JOIN rooms r ON r.id = t.room_id
        LEFT JOIN sections s ON s.id = t.section_id
        LEFT JOIN semesters sem ON sem.id = s.semester_id
        WHERE t.section_id = ?
          AND t.day = ?
          AND ? BETWEEN t.start_time AND t.end_time
        LIMIT 1
    `;

    db.query(sql, [secObj.id, day, tNorm], (err, rows) => {
        if (err) {
            console.error("section_time sql err:", err);
            return res.json({ answer: "Database error (section check)." });
        }

        // ---------- NOT FREE ----------
        if (rows?.length) {
            const r = rows[0];
            return res.json({
                answer:
`Section ${secObj.section_name} (${r.semester_name}) is not free on ${day} at ${tNorm}.
It has ${r.course_name} by ${r.faculty_name} in ${r.room_name} from ${r.start_time} to ${r.end_time}.`
            });
        }

        // ---------- FREE ----------
        return res.json({
            answer: `Section ${secObj.section_name} (${secObj.semester_name}) is free on ${day} at ${tNorm}.`
        });
    });

    return;
}


    res.json({ answer: "I did not understand the question." });
});

// ---------------------------------------------------------
app.listen(7000, "0.0.0.0", () => {
    console.log("Timetable backend running on port 7000");
});
