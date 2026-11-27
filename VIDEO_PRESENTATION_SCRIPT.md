# Course Compass Video Presentation Script

**Estimated length:** 5–6 minutes  
**Format:** screen recording with narration  
**Tip:** Replace `[Name]` with your name, or introduce your group. The narration is written so you can read it aloud; the notes in brackets are actions for the recording and are not spoken.

If someone else will record the video, they can prepare the app using [GROUPMATE_SETUP_GUIDE.md](GROUPMATE_SETUP_GUIDE.md).

## Before you record

- Start the app from the project folder with `python app.py` and open `http://127.0.0.1:5000`.
- Close unrelated browser tabs and hide notifications.
- Keep the project folder open in your editor for the Prolog explanation.
- Use the sample STEM assessment below so your demo matches the tested result.
- Speak slowly. Pause briefly after each screen change so viewers can read it.

## 1. Introduction — 0:00–0:35

**[Show the Course Compass home page.]**

“Hello, I’m [Name]. Today I’m presenting our Logic Programming project, Course Compass: a college course recommendation system using Prolog-based logical inference, strand alignment, and academic performance.

“Course Compass helps Senior High School students explore degree programs that may match their strand and subject strengths. The recommendations are academic guidance for exploration. They do not guarantee admission or career success.”

## 2. What the system does — 0:35–1:10

**[Point to the home page and the How it Works section.]**

“A student enters a grade level, chooses an SHS strand, and adds grades for subjects they have taken. The system then checks relevant course information and ranks suitable programs.

“Our knowledge base includes 33 example degree programs and five strands: STEM, ABM, HUMSS, GAS, and TVL. A student can leave a subject blank if they have not taken it. The system does not treat a missing grade as zero.”

## 3. Complete a sample assessment — 1:10–2:25

**[Click Find my course. Enter Grade 12, choose STEM, then enter these grades: Mathematics 95, General Physics 93, Science 94, English 85, Chemistry 91, Biology 90, and ICT 88. Leave other fields blank. Continue through the review screen and submit.]**

“For this demonstration, I’m using a Grade 12 STEM student. I’ll enter grades only for the subjects in this sample profile. The assessment is divided into steps so the student can review their information before submitting it.

“When I submit, Flask checks that the strand and grade values are valid. It then passes the assessment to SWI-Prolog. The browser displays the results returned by Prolog; the recommendation score is not calculated in JavaScript.”

## 4. Read the recommendations — 2:25–3:15

**[Show the results page. Point to the first recommendation, score, alignment, evidence, and details.]**

“Here are the ranked results. In this sample, Civil Engineering is first, with a suitability score of about 94.02 out of 100. The card also shows its strand alignment, the subject grades that contributed to the score, and a short course description.

“I can expand ‘How was this recommendation calculated?’ to inspect the academic score, alignment score, weighted subject contributions, and the Prolog facts used. ‘View course details’ shows possible careers and a preparation note. The other recommendations can also be expanded, and I can view the full ranked list or print the results.”

## 5. Explain the Prolog logic — 3:15–4:40

**[Switch to `prolog/knowledge_base.pl`. Show the Civil Engineering course fact, its STEM alignment, and its subject weights.]**

“The recommendation engine is organized around Prolog facts and rules. This course fact describes Civil Engineering. The alignment fact says STEM is directly aligned with this program. The subject-weight facts say which grades matter and how much they contribute.

“For Civil Engineering, Mathematics has a weight of 0.50, Physics 0.25, Science 0.15, and English 0.10. These weights add up to 1.0 for our sample, so the academic score is 95 times 0.50, plus 93 times 0.25, plus 94 times 0.15, plus 85 times 0.10. That gives 93.35.”

**[Switch to `prolog/recommendation_rules.pl`. Show `course_score/4`, `alignment_score/4`, and `suitability_score/9`.]**

“The general rules apply these facts across the course catalog. Prolog only uses grades that were entered and are relevant to a course. If some relevant grades are missing, it normalizes the available weights instead of filling in zeros. A course needs enough relevant evidence to be considered.

“The final score gives 90 percent weight to academic suitability and 10 percent to strand alignment. For this sample, the calculation is 93.35 times 0.90, plus 100 times 0.10. The result is 94.015, displayed as 94.02.”

**[Optionally show the query in the SWI-Prolog console.]**

```prolog
?- recommend_courses(stem,
     grades{math:95, physics:93, science:94, english:85,
            chemistry:91, biology:90, ict:88},
     TopFive).
```

“The rule evaluates eligible courses and returns the top five. Prolog uses unification to match a student’s strand and grades with course facts. Backtracking lets it examine other courses, and sorting places the results in ranked order. Cross-strand courses are still considered; strong subject evidence can allow one to rank above a strand-aligned course.”

## 6. Technology and testing — 4:40–5:15

**[Show the project folders, then briefly show `prolog/tests.pl` and its successful output.]**

“The frontend is built with HTML, CSS, and JavaScript. Flask serves the pages, validates assessment data, and communicates with SWI-Prolog. Prolog contains the recommendation facts, rules, calculations, explanations, and ranking logic. The project does not use a database, machine learning, or an external AI service.

“We also included Prolog tests for strand and course coverage, missing grades, ranking, cross-strand recommendations, and repeated assessments. The Prolog test suite currently passes all 13 tests.”

## 7. Closing — 5:15–5:35

**[Return to the results page or home page.]**

“To conclude, Course Compass demonstrates how Prolog facts and rules can make a recommendation system whose results can be inspected and explained. Its scores are project-defined academic guidance, so students should also check the official requirements of the colleges and degree programs they are considering. Thank you for watching.”

## Quick answers if your instructor asks

**Why use Prolog?**  
“Prolog lets us represent course information as facts and recommendation logic as rules. It can search for courses whose facts satisfy those rules, then calculate and rank the results.”

**What does a missing grade mean?**  
“It means we have no grade evidence for that subject. Prolog excludes it and normalizes the weights that remain instead of treating the subject as a zero.”

**Can a student receive a course outside their strand?**  
“Yes. The strand contributes 10 percent, while relevant academic grades contribute 90 percent. Cross-strand courses can rank highly when the entered grades provide strong evidence.”

**Are the scores scientifically validated?**  
“No. The weights and subject mappings are configurable assumptions for our class project. They are explainable, but they are not a validated career assessment.”
