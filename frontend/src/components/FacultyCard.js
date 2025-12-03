import React, { useState } from "react";

function FacultyCard() {
  const [faculty, setFaculty] = useState("");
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
        question: `Is ${faculty} free on ${day} at ${time}?`
      })
    });

    const data = await res.json();
    setResult(data.answer);
    setLoading(false);
  };

  return (
    <div className="card">
      <h2>Faculty Busy/Free Checker</h2>

      <input
        type="text"
        placeholder="Faculty name (e.g., SJ, Dr Sushma B)"
        value={faculty}
        onChange={(e) => setFaculty(e.target.value)}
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

export default FacultyCard;
