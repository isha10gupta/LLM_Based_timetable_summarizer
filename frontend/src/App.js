import React, { useState } from "react";
import FacultyCard from "./components/FacultyCard";
import SectionCard from "./components/SectionCard";
import QueryCard from "./components/QueryCard";
import "./App.css";

function App() {
  return (
    <div className="app-container">
      <h1 className="title">MSRIT Timetable Assistant</h1>

      <div className="grid-container">
        <FacultyCard />
        <SectionCard />
        <QueryCard />
      </div>
    </div>
  );
}

export default App;
