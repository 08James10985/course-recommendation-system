# Course Compass User Manual

Course Compass helps Senior High School students explore college programs that may fit their strand and subject strengths. It uses SWI-Prolog rules to calculate and rank suggestions. The results are academic guidance for exploration; they do not guarantee admission, eligibility, or career success.

If you are recording a class demonstration, use the [Video Presentation Script](VIDEO_PRESENTATION_SCRIPT.md) for narration and screen cues.

## 1. What you need

Before starting the website, install:

- **Python 3.10 or newer**
- **SWI-Prolog 10 or newer**

Both programs must be available in PowerShell. You can check them with:

```powershell
python --version
swipl --version
```

If `python` or `swipl` is not recognized, install the program or add its installation folder to your Windows `PATH`, then open a new PowerShell window.

## 2. Start Course Compass on Windows

Open PowerShell and move to the project folder:

```powershell
cd "C:\4thyr\Logic Programming\course-recommendation-system"
```

Create a virtual environment for this project. You only need to do this once:

```powershell
python -m venv .venv
```

Activate it each time you open a new terminal:

```powershell
.\.venv\Scripts\Activate.ps1
```

If PowerShell says script execution is disabled, allow scripts for this terminal only, then activate the environment again:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\.venv\Scripts\Activate.ps1
```

Install the project dependency. Repeat this if the project is set up on a new computer:

```powershell
python -m pip install -r requirements.txt
```

Start the website:

```powershell
python app.py
```

When Flask starts, leave that PowerShell window open. Open a browser and visit:

```text
http://127.0.0.1:5000
```

Use the **Dark mode / Light mode** control in the top navigation to switch themes. Your choice is saved in this browser. Before you choose, the page follows your computer’s appearance setting. Text, form fields, cards, and result badges use a high-contrast dark palette for readability.

To stop the website, return to PowerShell and press **Ctrl+C**. To start it again, run `python app.py` from the project folder with the virtual environment activated.

## 3. Complete a student assessment

1. On the home page, choose **Find my course**.
2. Enter your grade level. Your name is optional.
3. Choose your SHS strand: STEM, ABM, HUMSS, GAS, or TVL.
4. If you selected TVL, you may also choose a specialization.
5. Enter grades for subjects you have taken. Leave a subject blank if you have not taken it. Grades must be numbers from **0 to 100**.
6. Review your information and grades.
7. Choose **Find my matches**. Course Compass sends the assessment to SWI-Prolog for scoring.
8. Review the ranked recommendations. Expand **How was this recommendation calculated?** to see the score breakdown and Prolog facts. Expand **View course details** to see careers and preparation notes.
9. Choose **View all recommendations** for the full ranked list, **Print results** for a paper or PDF copy, or **Retake** to start another assessment.

## 4. Understand your results

Each recommendation shows a course, rank, suitability score, strand alignment, evidence label, and relevant subject strengths.

The score combines two parts:

```text
Final score = (Academic suitability × 0.90) + (Strand alignment × 0.10)
```

Academic suitability is a weighted average of the grades you entered for subjects relevant to that course. The available subject weights are normalized, so a blank subject is **excluded** rather than counted as a zero. A course is ranked only when enough relevant subject-weight information is available. A recommendation marked **Limited evidence** has less grade information behind its academic score.

Strand alignment contributes 10% of the score:

| Alignment | Score used |
|---|---:|
| Directly aligned | 100 |
| Partially aligned | 80 |
| Cross-strand | 60 |

Because academic evidence makes up most of the score, a cross-strand course can rank above an aligned course when the entered grades support it. The weights and mappings are project-defined examples, not validated career assessment criteria.

## 5. About your information

The website does not require an account or database. Flask validates the assessment and sends it to a fresh SWI-Prolog process for that request. The recommendation response is held in the current browser tab so the results page can display it. Starting a new assessment replaces the current tab’s result.

The optional name is displayed on the result page. Avoid entering sensitive personal information.

## 6. Common problems

### The browser cannot connect to `127.0.0.1:5000`

Check that `python app.py` is still running and that PowerShell has not been closed. Confirm that you opened the address exactly as shown.

### `python` is not recognized

Install Python 3.10 or newer, make sure the Python launcher is available in `PATH`, then open a new PowerShell window and try `python --version` again.

### `swipl` is not recognized or recommendations fail

Install SWI-Prolog and make sure its `bin` directory is in `PATH`. The app can also be pointed to the executable directly. In PowerShell, set the variable before starting Flask (adjust the path if SWI-Prolog is installed elsewhere):

```powershell
$env:SWIPL_EXECUTABLE = "C:\Program Files\swipl\bin\swipl.exe"
python app.py
```

To check the Prolog rules independently, open another PowerShell window and run:

```powershell
cd "C:\4thyr\Logic Programming\course-recommendation-system\prolog"
swipl -q -s tests.pl
```

### The assessment says there is not enough information

Enter grades for more subjects you have taken, especially subjects related to the programs you want to explore. Do not enter a grade for a subject you have not taken.

### A grade or subject is rejected

Grades must be numeric and within **0–100**. The form only accepts subjects configured for the selected strand. Subject and strand examples can be changed in `prolog/knowledge_base.pl` to match the curriculum used by your class.

### I changed code but the page still looks the same

Stop Flask with **Ctrl+C**, start it again with `python app.py`, and refresh the browser. If needed, force-refresh with **Ctrl+F5**.

## 7. Project files

- `app.py` — Flask pages, endpoints, and input validation.
- `prolog/knowledge_base.pl` — strands, subjects, courses, alignments, and weights.
- `prolog/recommendation_rules.pl` — Prolog scoring, explanations, and ranking rules.
- `prolog/tests.pl` — tests for the Prolog rules.
- `templates/` — website pages.
- `static/css/style.css` — layout, colors, and responsive styling.
- `static/js/` — assessment form and results display behavior.
- `tests/` — Python API and recommendation integration tests.

## 8. Testing

With SWI-Prolog installed, run the Prolog tests:

```powershell
cd "C:\4thyr\Logic Programming\course-recommendation-system\prolog"
swipl -q -s tests.pl
```

With the virtual environment activated and Flask installed, run the Python tests from the project folder:

```powershell
python -m unittest discover -s tests -v
```
