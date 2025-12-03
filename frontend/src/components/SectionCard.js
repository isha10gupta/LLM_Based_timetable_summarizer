import React, { useState } from "react";

function SectionCard() {
  const [section, setSection] = useState("");
  const [day, setDay] = useState("");
  const [time, setTime] = useState("");
  const [result, setResult] = useState("");
  const [loading, setLoading] = useState(false);

  const handleCheck = async () => {
    setLoading(true);
    const res = await fetch("http://127.0.0.1:7000/ask", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        question: `Is ${section} free on ${day} at ${time}?`
      })
    });

    const data = await res.json();
    setResult(data.answer);
    setLoading(false);
  };

  return (
    <div className="card">
      <h2>Section Class Checker</h2>

      <input
        type="text"
        placeholder="Section (e.g., 5A, 7B)"
        value={section}
        onChange={(e) => setSection(e.target.value)}
      />

      <select value={day} onChange={(e) => setDay(e.target.value)}>
        <option value="">Select Day</option>
        {["Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"].map(d => (
          <option key={d} value={d}>{d}</option>
        ))}
      </select>

      <input
        type="time"
        value={time}
        onChange={(e) => setTime(e.target.value)}
      />

      <button onClick={handleCheck}>Check</button>

      {loading ? <p className="loading">Checking...</p> : <p className="result">{result}</p>}
    </div>
  );
}

export default SectionCard;
