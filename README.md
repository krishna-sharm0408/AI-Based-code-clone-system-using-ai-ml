# CloneGuard AI — AI-Based Code Clone Detection and Analysis System

A full-stack Machine Learning and Deep Learning application for detecting and analyzing software code clones, trained on **28,000 real-world Java function pairs** from the **CodeXGLUE BigCloneBench** benchmark.

---

## Key Features
- **Verified Real-World Dataset:** Curated, balanced, leak-free subset (`20,000` train / `4,000` validation / `4,000` test pairs) from `google/code_x_glue_cc_clone_detection_big_clone_bench` with zero function-ID overlap across splits.
- **Multi-Stage Preprocessing & AST Pipeline:** Comment removal, whitespace normalization, language-aware tokenization, identifier normalization (`VAR_0`, `VAR_1`, ...), and AST structural analysis (`javalang` for Java, `ast` for Python, structural fallback for C/C++/JS).
- **5 Trained ML & Deep Learning Models:**
  1. **Siamese BiLSTM (PyTorch + CUDA)** — **84.98% Accuracy, 0.9238 ROC-AUC**
  2. **XGBoost (28 Lexical + AST Features)** — **78.90% Accuracy, 0.8644 ROC-AUC**
  3. **SVM RBF (28 Lexical + AST Features)** — **78.75% Accuracy, 0.8576 ROC-AUC**
  4. **Random Forest (5-Fold CV + 28 Features)** — **78.55% Accuracy, 0.8590 ROC-AUC**
  5. **TF-IDF + Logistic Regression** — **57.73% Accuracy, 0.6184 ROC-AUC**
- **Transparent Clone Categorization:** Deterministic verification for Type 1 (Exact) and Type 2 (Renamed) clones, plus clearly labeled experimental heuristics for Type 3 and Type 4.
- **FastAPI + SQLite Backend:** REST API with single-pair comparison, file upload, multi-file pairwise comparison, batch comparison, model metrics, and persistent analysis history.
- **React.js Dashboard:** 7 interactive pages (Dashboard, Code Clone Detection, Side-by-Side Comparison, Dataset Info, Model Performance, Analysis History, About Project).

---

## Project Structure
```text
├── backend/
│   ├── main.py                  # FastAPI entrypoint
│   ├── routes/api.py            # REST API endpoints
│   ├── services/inference_service.py
│   ├── models/siamese_bilstm.py # PyTorch Siamese BiLSTM
│   ├── preprocessing/           # Cleaner, tokenizer, AST analyzer, feature extractor
│   ├── detection/               # Type 1-4 clone classifier
│   └── utils/database.py        # SQLite persistence
├── frontend/                    # React + Vite dashboard
├── scripts/
│   ├── download_dataset.py      # Downloads & verifies BigCloneBench splits
│   └── train_models.py          # Trains & evaluates all 5 models + charts
├── data/
│   ├── raw/                     # Raw streamed Parquet splits
│   ├── splits/                  # Leak-free train/val/test splits
│   ├── processed/               # Cached 28-D feature vectors & normalized tokens
│   └── metadata/                # dataset_metadata.json & DATASET_DOCUMENTATION.md
├── models/                      # Saved model weights & evaluation charts
├── tests/                       # Pytest unit, API, model, and DB tests
├── reports/                     # Academic project report
├── requirements.txt
├── .env.example
└── start_app.ps1                # Windows one-command launcher
```

---

## Setup & Execution Instructions (Windows 10/11)

### 1. Python Environment
```powershell
uv venv .venv --python 3.11
uv pip install --python .venv\Scripts\python.exe -r requirements.txt
# Optional GPU PyTorch:
uv pip install --python .venv\Scripts\python.exe torch --index-url https://download.pytorch.org/whl/cu124
```

### 2. Download Dataset (Already Included in `data/`)
```powershell
.venv\Scripts\python.exe scripts\download_dataset.py
```

### 3. Train & Evaluate Models (Already Trained in `models/`)
```powershell
.venv\Scripts\python.exe scripts\train_models.py
```

### 4. Start Backend & Frontend
**Option A (One-Command Windows Launcher):**
```powershell
.\start_app.ps1
```

**Option B (Manual Terminals):**
- Backend:
  ```powershell
  .venv\Scripts\python.exe -m uvicorn backend.main:app --host 127.0.0.1 --port 8000
  ```
- Frontend:
  ```powershell
  cd frontend
  npm install
  npm run dev
  ```
Open `http://127.0.0.1:5173` in your browser (API docs at `http://127.0.0.1:8000/docs`).

### 5. Run Tests
```powershell
.venv\Scripts\python.exe -m pytest -v tests/
```
