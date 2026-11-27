"""Flask web interface; all recommendation math runs in SWI-Prolog."""
from __future__ import annotations

import json
import os
import re
import subprocess
from pathlib import Path

from flask import Flask, jsonify, render_template, request

ROOT = Path(__file__).resolve().parent
PROLOG_FILE = ROOT / "prolog" / "recommendation_rules.pl"
SWIPL = os.environ.get("SWIPL_EXECUTABLE", "swipl")
app = Flask(__name__)


class PrologServiceError(RuntimeError):
    pass


def ask_prolog(payload: dict) -> dict:
    """Send one JSON request to a fresh SWI-Prolog process (no shared state)."""
    try:
        completed = subprocess.run(
            [SWIPL, "-q", "-s", str(PROLOG_FILE), "-g", "main"],
            input=json.dumps(payload), text=True, capture_output=True,
            cwd=ROOT / "prolog", timeout=15, check=False,
        )
    except (OSError, subprocess.TimeoutExpired) as exc:
        raise PrologServiceError(str(exc)) from exc
    if completed.returncode != 0:
        raise PrologServiceError(completed.stderr.strip() or "SWI-Prolog returned an error")
    try:
        data = json.loads(completed.stdout)
    except json.JSONDecodeError as exc:
        raise PrologServiceError(completed.stderr.strip() or "Invalid response from SWI-Prolog") from exc
    if "error" in data:
        raise PrologServiceError(data["error"])
    return data


def prolog_error(exc: Exception):
    return jsonify({"error": "Recommendation service is unavailable.", "detail": str(exc)}), 503


@app.get("/")
def index():
    return render_template("index.html")


@app.get("/assessment")
def assessment():
    return render_template("assessment.html")


@app.get("/about")
def about():
    return render_template("about.html")


@app.get("/results")
def results():
    return render_template("results.html")


@app.get("/api/strands")
def get_strands():
    try:
        return jsonify(ask_prolog({"action": "strands"}))
    except PrologServiceError as exc:
        return prolog_error(exc)


@app.get("/api/subjects")
def get_subjects():
    strand = request.args.get("strand", "").lower()
    if not re.fullmatch(r"(stem|abm|humss|gas|tvl)", strand):
        return jsonify({"error": "Choose a supported SHS strand."}), 400
    try:
        return jsonify(ask_prolog({"action": "subjects", "strand": strand}))
    except PrologServiceError as exc:
        return prolog_error(exc)


@app.get("/api/courses")
def get_courses():
    try:
        return jsonify(ask_prolog({"action": "courses"}))
    except PrologServiceError as exc:
        return prolog_error(exc)


@app.post("/api/recommend")
def recommend():
    body = request.get_json(silent=True)
    if not isinstance(body, dict):
        return jsonify({"error": "Send assessment data as JSON."}), 400
    strand = body.get("strand")
    if not isinstance(strand, str) or strand not in {"stem", "abm", "humss", "gas", "tvl"}:
        return jsonify({"error": "Choose a supported SHS strand."}), 400
    grade_level = body.get("grade_level")
    if isinstance(grade_level, bool) or not isinstance(grade_level, (str, int)) or grade_level not in {"11", "12", 11, 12}:
        return jsonify({"error": "Grade level must be 11 or 12."}), 400
    name = body.get("name", "")
    if not isinstance(name, str) or len(name.strip()) > 80:
        return jsonify({"error": "Name must be 80 characters or fewer."}), 400
    grades = body.get("grades")
    if not isinstance(grades, dict) or not grades:
        return jsonify({"error": "Enter at least one subject grade."}), 400
    try:
        subjects = ask_prolog({"action": "subjects", "strand": strand})["subjects"]
    except PrologServiceError as exc:
        return prolog_error(exc)
    allowed = {subject["id"] for subject in subjects if subject["id"] != "ict_specialization"}
    clean_grades = {}
    for subject, grade in grades.items():
        if subject not in allowed:
            return jsonify({"error": f"Subject '{subject}' is not available for the selected strand."}), 400
        if isinstance(grade, bool) or not isinstance(grade, (int, float)) or not 0 <= grade <= 100:
            return jsonify({"error": "Grades must be numeric values from 0 to 100."}), 400
        clean_grades[subject] = float(grade)
    specialization = body.get("specialization", "")
    if strand == "tvl" and (not isinstance(specialization, str) or specialization not in {"", "ict", "home_economics", "industrial_arts", "agri_fishery"}):
        return jsonify({"error": "Choose a valid TVL specialization."}), 400
    payload = {
        "action": "recommend", "name": name.strip() or "Student",
        "grade_level": str(grade_level), "strand": strand, "grades": clean_grades,
    }
    try:
        result = ask_prolog(payload)
    except PrologServiceError as exc:
        return prolog_error(exc)
    if not result["recommendations"]:
        return jsonify({"error": "There is not enough relevant grade information to score a course yet. Add grades for more of your strand subjects."}), 422
    result["student"]["specialization"] = specialization
    return jsonify(result)


@app.errorhandler(404)
def not_found(_error):
    return render_template("404.html"), 404


if __name__ == "__main__":
    app.run(debug=os.environ.get("FLASK_DEBUG") == "1")
