# JobMate — AI Resume & Job Application Studio

A personal-use, single-user AI job assistant. No accounts, no cloud — runs entirely on your machine.

## What It Does
- **Drag-and-drop resume upload** — PDF, DOCX, TXT, or MD (server-side text extraction)
- **4-Step Optimization Pipeline:**
  1. Score & gap analysis (keyword overlap, skills, outcomes, role fit)
  2. XYZ bullet rewrites (Google formula, metric-driven, ≤20 words)
  3. ATS audit (special characters, formatting, keyword density)
  4. Hiring manager review (final score, what to change to hit 80%)
- **Score card** — visual breakdown; warns if < 80/100 before applying
- **Job discovery** — AI ranks the 20 best-fit roles for your profile
- **Application queue** — manage, track, and update status per job
- **Per-job tailoring** — each application gets a tailored resume version
- **Cover letter generation** — company-specific, metric-led, under 350 words
- **Score warning** — a hard warning blocks applying with a score < 80, with option to proceed anyway

---

## Setup (5 minutes)

### 1. Get an Anthropic API key
Go to https://console.anthropic.com → API Keys → Create Key

### 2. Configure environment
```bash
cp .env.example .env
# Open .env and set: ANTHROPIC_API_KEY=sk-ant-...
```

### 3. Create a virtual environment and install dependencies

**Windows (PowerShell):**
```powershell
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
```

**Mac / Linux:**
```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

### 4. Start the server
```bash
python app.py
```

### 5. Open in browser
```
http://localhost:5000
```

---

## File Structure
```
jobmate/
├── app.py              ← Flask API (resume upload + all Claude-powered endpoints)
├── requirements.txt
├── .env.example        ← copy to .env and add your API key
├── static/
│   └── index.html      ← Full React SPA (no build step needed)
└── README.md
```

---

## API Endpoints

| Method | Path | Description |
|--------|------|-------------|
| POST | /api/resume/upload | Upload PDF/DOCX/TXT/MD, get extracted text |
| POST | /api/analyze | Score & gap analysis (Step 1) |
| POST | /api/tailor/bullets | XYZ bullet rewrites (Step 2) |
| POST | /api/tailor/ats | ATS audit (Step 3) |
| POST | /api/tailor/hm-review | Hiring manager review (Step 4) |
| POST | /api/tailor/finalize | Produce full tailored resume |
| POST | /api/jobs/search | Find 20 best-fit job roles |
| POST | /api/cover-letter | Generate cover letter |
| POST | /api/apply/extract-fields | Pre-fill application form fields |

---

## Notes on Auto-Apply
JobMate is a **guided application assistant**, not a fully autonomous bot. It:
- Tailors your resume and generates a cover letter per role
- Opens the job board link for you to submit
- Pre-fills what it can and prompts you for missing fields
- Requires **you** to click Submit on the job board

This is intentional — fully automated job submissions violate most job board ToS and reduce application quality. JobMate makes each application take ~2 minutes instead of 20.

---

## Tech Notes
- **Model:** `claude-sonnet-4-6` (set in `app.py` as `MODEL`)
- **File parsing:** `pypdf` for PDF, `python-docx` for DOCX
- **Upload cap:** 10 MB
- **Persistence:** browser sessionStorage (resume text, queue, tailored output)
