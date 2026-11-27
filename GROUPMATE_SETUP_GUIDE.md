# Groupmate Setup Guide: Run Course Compass on Windows

Use these steps on the laptop that will be used to record the project video. They do not require your GitHub password because the repository is public.

## 1. Install the required programs

Install these programs if they are not already on the laptop:

- [Git for Windows](https://git-scm.com/download/win)
- [Python 3.10 or newer](https://www.python.org/downloads/windows/). During installation, enable **Add Python to PATH** if the installer offers that option.
- [SWI-Prolog 10 or newer](https://www.swi-prolog.org/download/stable)

After installing, open a **new PowerShell** window and check that all three commands work:

```powershell
git --version
python --version
swipl --version
```

If PowerShell says a command is not recognized, finish its installation or add it to `PATH`, then open a new PowerShell window and try again.

## 2. Download the project from GitHub

Open PowerShell in the folder where you want to keep the project. For example, open File Explorer, go to Documents, click the address bar, type `powershell`, and press Enter.

Clone the public repository:

```powershell
git clone https://github.com/08James10985/course-recommendation-system.git
```

Enter the downloaded project folder:

```powershell
cd .\course-recommendation-system
```

You now have a local copy. To get later changes from GitHub, open PowerShell in this folder and run:

```powershell
git pull
```

## 3. Set up Flask

Create a project-specific Python environment. Do this once on the laptop:

```powershell
python -m venv .venv
```

Activate it each time you open a new PowerShell window to work on the app:

```powershell
.\.venv\Scripts\Activate.ps1
```

If PowerShell blocks activation, allow it for this terminal only and activate again:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\.venv\Scripts\Activate.ps1
```

Install Flask and the project’s Python requirements:

```powershell
python -m pip install -r requirements.txt
```

## 4. Confirm SWI-Prolog and test the rules

From the project folder, run:

```powershell
swipl --version
```

Then run the Prolog tests:

```powershell
cd .\prolog
swipl -q -s tests.pl
cd ..
```

The tests should report that all 13 checks passed. If `swipl` works in the first check, Flask should be able to call it too.

If SWI-Prolog is installed but `swipl` is not on `PATH`, set its executable path in the same PowerShell window before starting the app. The example below uses the common Windows installer location:

```powershell
$env:SWIPL_EXECUTABLE = "C:\Program Files\swipl\bin\swipl.exe"
& $env:SWIPL_EXECUTABLE --version
```

If SWI-Prolog is installed elsewhere, change the path to the actual location of `swipl.exe`.

## 5. Start the website

Make sure PowerShell is in the project folder and the virtual environment is active. Start Flask:

```powershell
python app.py
```

Leave this PowerShell window open while recording. Open a browser on the same laptop and go to:

```text
http://127.0.0.1:5000
```

The address is local to that laptop. The groupmate should record the website in a browser on the computer running Flask.

To stop the server, return to PowerShell and press **Ctrl+C**.

## 6. Prepare the sample demo

For the example in the video script, choose **Grade 12** and **STEM**, then enter these grades:

| Subject | Grade |
|---|---:|
| Mathematics | 95 |
| General Physics | 93 |
| Science | 94 |
| English | 85 |
| Chemistry | 91 |
| Biology | 90 |
| ICT | 88 |

Leave other subjects blank. Submit the assessment. Civil Engineering should appear as the first recommendation with a score of about **94.02**. The exact top recommendation and score can change if different grades are entered.

Open `VIDEO_PRESENTATION_SCRIPT.md` in the project folder for the narration and screen-by-screen recording cues.

## Troubleshooting

**The browser says the site cannot be reached:** confirm `python app.py` is still running, then try `http://127.0.0.1:5000` again.

**The terminal says `No module named flask`:** activate `.venv` and run `python -m pip install -r requirements.txt` again.

**The app says the recommendation service is unavailable:** run `swipl --version`. If it is not found, follow the `SWIPL_EXECUTABLE` step above or add SWI-Prolog to `PATH`.

**The page still looks old after a code update:** stop Flask with **Ctrl+C**, run `git pull`, start it again with `python app.py`, then refresh the browser with **Ctrl+F5**.

**The app says there is not enough grade information:** enter more grades for subjects the student has actually taken. Do not enter invented grades.
