import React, { useState } from "react";

function QueryCard() {
  const [query, setQuery] = useState("");
  const [result, setResult] = useState("");
  const [loading, setLoading] = useState(false);

  // Voice states
  const [listening, setListening] = useState(false);

  // ----------------------------------------------------
  // TEXT-TO-SPEECH
  // ----------------------------------------------------
  const speak = (text) => {
    const msg = new SpeechSynthesisUtterance(text);
    msg.lang = "en-IN";
    msg.rate = 1;
    window.speechSynthesis.speak(msg);
  };

  // ----------------------------------------------------
  // VOICE INPUT (MIC)
  // ----------------------------------------------------
  const startListening = () => {
    const SpeechRecognition =
      window.SpeechRecognition || window.webkitSpeechRecognition;

    if (!SpeechRecognition) {
      alert("Voice recognition is not supported on this browser.");
      return;
    }

    const recognition = new SpeechRecognition();
    recognition.lang = "en-IN";
    recognition.interimResults = false;
    recognition.maxAlternatives = 1;

    recognition.start();
    setListening(true);

    recognition.onresult = (event) => {
      const text = event.results[0][0].transcript;
      setQuery(text);
      setListening(false);
    };

    recognition.onerror = () => setListening(false);
  };

  // ----------------------------------------------------
  // ASK BACKEND
  // ----------------------------------------------------
  const ask = async () => {
    if (!query.trim()) {
      setResult("Please enter a question.");
      return;
    }

    setLoading(true);

    const res = await fetch("http://127.0.0.1:7000/ask", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ question: query })
    });

    const data = await res.json();
    setResult(data.answer);

    speak(data.answer); // 🔊 Speak out answer

    setLoading(false);
  };

  // ----------------------------------------------------
  // UI RETURN (ONLY ONE)
  // ----------------------------------------------------
  return (
    <div className="card">
      <h2>General Query</h2>

      <textarea
        placeholder="Ask anything (e.g., Is SJ free on Monday at 13:45?)"
        value={query}
        onChange={(e) => setQuery(e.target.value)}
      ></textarea>

      {/* 🎤 MIC BUTTON */}
      <button
  onClick={startListening}
  className="mic-button"
  style={{
    background: listening ? "red" : "#0033aa"
  }}
>
  🎤
</button>


      <br />

      {/* ASK BUTTON */}
      <button
        onClick={ask}
        className="ask-button"
        style={{
          marginTop: "15px",
          background: "#0033aa",
          padding: "10px 20px",
          color: "white",
          borderRadius: "6px",
          border: "none",
          cursor: "pointer",
          fontWeight: "bold"
        }}
      >
        Ask
      </button>

      {loading ? (
        <p className="loading">Checking...</p>
      ) : (
        <p className="result">{result}</p>
      )}
    </div>
  );
}

export default QueryCard;
