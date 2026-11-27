# Course Compass

**College Course Recommendation System Using Prolog-Based Logical Inference, Strand Alignment, and Academic Performance**

Course Compass is a classroom project that helps graduating Senior High School students explore college degree programs using their SHS strand and grades. SWI-Prolog is the recommendation engine: it matches course facts, evaluates supplied academic evidence, calculates weighted scores, and ranks programs. Flask validates requests and presents the results; it does not calculate recommendations.

The score weights and competency mappings are configurable project assumptions. They are not scientifically validated career measures and must not be treated as admissions or career guarantees.

For step-by-step instructions for students and first-time Windows users, see the [Course Compass User Manual](USER_MANUAL.md).

For a screen-recording walkthrough, see the [Video Presentation Script](VIDEO_PRESENTATION_SCRIPT.md).

For another team member setting up the public GitHub copy on a Windows laptop, see the [Groupmate Setup Guide](GROUPMATE_SETUP_GUIDE.md).

## Features

- 33 example degree programs across technology, engineering, business, science, health, humanities, education, services, agriculture, and public service.
- STEM, ABM, HUMSS, GAS, and TVL strand configurations, with optional TVL specialization.
- Strand-specific subject fields; students may leave unstudied subjects blank.
- Prolog-based weighted scoring, ranking, evidence thresholds, and explanations.
- Cross-strand recommendations remain possible and can outrank aligned programs when the available grade evidence supports them.
- Results include course details, careers, subject contributions, the Prolog facts used, and preparation notes.
- Independent SWI-Prolog process per request, so assessment data is not held in shared Prolog state.
- Responsive multi-step assessment, print-friendly results, and a project explanation page.
- Persistent light and dark themes with keyboard controls, accessible labels, and high-contrast form and result styles.

## Project structure

```text
course-recommendation-system/
├── app.py
├── requirements.txt
├── README.md
├── prolog/
│   ├── knowledge_base.pl
│   ├── recommendation_rules.pl
│   └── tests.pl
├── templates/
│   ├── base.html
│   ├── index.html
│   ├── assessment.html
│   ├── results.html
│   ├── about.html
│   └── 404.html
├── static/
│   ├── css/style.css
│   └── js/{assessment.js,results.js}
└── tests/
    ├── test_api.py
    └── test_recommendations.py
```

## Architecture and flow

```mermaid
flowchart TD
    A[Student opens assessment] --> B[Select strand and enter grades]
    B --> C[Browser sends JSON to Flask]
    C --> D{Validate fields and grade range}
    D -- Invalid --> E[Return helpful validation error]
    D -- Valid --> F[Start isolated SWI-Prolog process]
    F --> G[Load facts and generic recommendation rules]
    G --> H[Find available weighted subject evidence]
    H --> I[Calculate academic and alignment scores]
    I --> J[Sort deterministically and return top five]
    J --> K[Show scores, facts, explanations, and course details]
```

### Input–Process–Output framework

| Input | Process | Output |
|---|---|---|
| Grade level, SHS strand, optional TVL specialization, and grades the student has taken | Flask validates values; Prolog unifies strand and course facts, finds available subject weights, normalizes the weights, scores eligible courses, and sorts them | Up to five ranked programs with score, alignment, relevant evidence, explanations, careers, and preparation notes |

## Recommendation algorithm

For a course, Prolog uses only subject grades the student supplied and that have a configured course weight. It does not turn missing grades into zero. The available subject weights are normalized:

```text
Academic suitability = sum(grade × configured weight) / sum(available configured weights)
Final suitability = (Academic suitability × 0.90) + (strand alignment score × 0.10)
```

Alignment scores are 100 for directly aligned strands, 80 for partially aligned strands, and 60 for cross-strand programs. A course needs at least 0.25 of its configured subject weight represented by supplied grades to be ranked. Recommendations below 0.50 available weight are labeled as having limited evidence. Scores are bounded by the grade and alignment ranges of 0–100.

Ties are resolved by course identifier, producing deterministic ranking. Because strand alignment contributes only 10%, strong subject evidence for a cross-strand course can outrank a strand-aligned course. These settings are in `prolog/knowledge_base.pl`.

## Prolog concepts used

- **Facts:** `strand/3`, `subject/3`, `course/6`, `subject_weight/3`, and `aligned/4` describe the knowledge base.
- **Rules:** `recommendation/3`, `course_score/4`, `alignment_score/4`, and `suitability_score/9` infer and score matches from facts and supplied grades.
- **Unification:** shared variables connect the chosen strand, subject weights, and course records.
- **Backtracking:** `findall/3` evaluates every eligible course and gathers its explanations.
- **List processing:** grade contributions and ranked recommendations are accumulated and sorted.
- **Arithmetic:** `is/2` calculates weighted totals and final scores.
- **Negation and comparisons:** evidence thresholds and numeric bounds decide which courses are eligible.

Useful classroom queries (run from the `prolog` directory):

```prolog
?- course(Id, Name, Abbreviation).
?- aligned(stem, Course).
?- subject_weight(computer_science, Subject, Weight).
?- recommend_courses(stem, grades{math:95, ict:92, english:88}, TopFive).
?- suitability_score(stem, computer_science, grades{math:95, ict:92, english:88}, Score).
```

## Installation on Windows

1. Install **SWI-Prolog 10 or newer** from the official SWI-Prolog site. Confirm that `swipl.exe` is on `PATH` by running `swipl --version` in PowerShell. If it is not on `PATH`, set `SWIPL_EXECUTABLE` to the full path of `swipl.exe`.
2. Install Python 3.10 or newer and make sure `python` and `py` work in a new terminal.
3. From this project directory, create and activate a virtual environment:

   ```powershell
   py -m venv .venv
   .\.venv\Scripts\Activate.ps1
   python -m pip install -r requirements.txt
   ```

4. Start the web application:

   ```powershell
   python app.py
   ```

5. Open `http://127.0.0.1:5000` in your browser.

The Prolog integration uses the `swipl` command-line JSON interface, so PySwip and a database are not needed. Each request starts a fresh process, loads the local rules, receives one JSON input object, and returns one JSON response.

## API endpoints

- `GET /api/strands` — configured strands.
- `GET /api/subjects?strand=stem` — subjects displayed for a strand.
- `GET /api/courses` — course catalog.
- `POST /api/recommend` — validated student assessment and Prolog results.

Example request:

```json
{
  "name": "Alex",
  "grade_level": "12",
  "strand": "stem",
  "specialization": "",
  "grades": {"math": 95, "science": 91, "ict": 94, "english": 88}
}
```

The backend accepts only known strand and subject identifiers and numeric grades from 0 through 100. It builds the Prolog request from validated JSON structures, never by interpolating raw input into executable Prolog source.

## Tests

Run Prolog rule tests:

```powershell
cd prolog
swipl -q -s tests.pl
cd ..
```

Run Flask API and integration tests (after installing requirements):

```powershell
python -m unittest discover -s tests -v
```

The current Prolog suite checks strand and course coverage, STEM/ABM/HUMSS/TVL profiles, missing-grade normalization, cross-strand ranking, deterministic ties, insufficient evidence, and consecutive assessments. Python tests additionally check routes and invalid submissions.

## Troubleshooting

- **`swipl` is not recognized:** add the SWI-Prolog `bin` directory to `PATH`, or set `SWIPL_EXECUTABLE` to the full executable path.
- **Recommendation service unavailable:** run `swipl --version`, then try `cd prolog; swipl -q -s tests.pl` to check the knowledge base and rules.
- **No recommendations:** enter grades for more relevant subjects. A course needs at least 0.25 total configured subject weight in available evidence.
- **A subject is rejected:** select a strand that offers that subject in the configured `subject/3` facts. Update that knowledge base if your school uses a different curriculum.
- **PowerShell blocks activation:** use `Set-ExecutionPolicy -Scope Process Bypass` for the current terminal, or run `.venv\Scripts\python.exe -m pip install -r requirements.txt` and `.venv\Scripts\python.exe app.py` without activating.

## Limitations

Course offerings, requirements, and SHS curricula differ between colleges and schools. This initial version uses editable examples rather than a universal curriculum. The scores are transparent rule outputs, not validated psychometric results or admissions predictions. Students should compare the results with official program prerequisites and speak with a school guidance counselor.
