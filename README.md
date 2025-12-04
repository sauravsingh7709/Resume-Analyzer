# MatchHire — Local Run Instructions

This repository contains a Streamlit-based resume analyzer. The UI entrypoint is `resume-analyzer/home.py`.

Prerequisites
- Python 3.8+ installed and on `PATH`.

Quick start (PowerShell)

1. Open PowerShell and change to the project root:

```powershell
cd "C:\Users\Saurav kumar\OneDrive\Desktop\MatchHire\MatchHire-main"
```

2. (Optional) Allow script execution for this session:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

3. Create a `.env` file (copy from `.env.example`) and add your Gemini API key:

```text
GEMINI_API_KEY=your_real_gemini_api_key_here
```

4. Run the helper script which will create a virtual environment, install dependencies, load `.env`, and start Streamlit:

```powershell
.\run_local.ps1
```

5. The app will open at `http://localhost:8501` (or Streamlit will print the URL).

Notes
- If you prefer manual steps: create and activate a venv, then `pip install -r requirements.txt`, then run `streamlit run resume-analyzer/home.py`.
- Keep your real API keys secret. Do not commit `.env` to source control.
