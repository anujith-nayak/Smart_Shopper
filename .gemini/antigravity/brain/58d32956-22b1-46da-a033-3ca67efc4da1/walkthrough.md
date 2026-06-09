# Smart Shopper Implementation Walkthrough

Smart Shopper is an intelligent, high-fidelity dark-themed shopping assistant web application. It features a React (Vite + TailwindCSS + Framer Motion) frontend and a FastAPI (SQLite + SQLAlchemy) backend with a custom rules-based AI advisor.

## What Was Built

### 1. Backend Service (FastAPI + SQLite)
Located at `C:\Users\Anujith\.gemini\antigravity\scratch\smart-shopper\backend`

*   **[database.py](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/backend/app/database.py):** Initializes SQLAlchemy engine connected to `shopping.db` SQLite database.
*   **[models.py](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/backend/app/models.py):** Defines core tables:
    *   `ShoppingSession`: Name, target budget, actual cost, savings, status (planned, active, completed).
    *   `SessionItem`: Quantities, units, categories, estimated/actual price, purchase completion, unplanned/impulse status.
    *   `ProductOption`: Individual packaging options, brand pricing, effective calculations, rankings, labels.
    *   `ComboPack` & `ComboItem`: Contents of promotional kits/combos.
*   **[schemas.py](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/backend/app/schemas.py):** Pydantic validation structures.
*   **[ai_engine.py](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/backend/app/ai_engine.py):** Intelligent calculations:
    *   *Normalization:* Converts grams to kilograms, milliliters to liters, and pieces/units uniformly.
    *   *Brand Comparison Engine:* Computes unit prices, sorts options, ranks deals, and labels items as `Best Deal`, `Smart Buy`, or `Overpriced`.
    *   *Combo Optimizer:* Split-tests package bundles vs. buying equivalents separately, recommending the cheaper choice.
    *   *Aura Assistant:* Formulates dynamic, page-specific insights (snack tracking, impulse alarms, budget reminders).
*   **[crud.py](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/backend/app/crud.py):** Handles DB transactions and auto-aggregates savings and stats.
*   **[main.py](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/backend/app/main.py):** Exposes JSON API endpoints and mounts CORS middleware.
*   **[seed_db.py](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/backend/seed_db.py):** Database seeder that adds historical completed sessions for rich analytics dashboard view on launch.

### 2. Frontend Web App (React + Vite)
Located at `C:\Users\Anujith\.gemini\antigravity\scratch\smart-shopper\frontend`

*   **[FloatingNav.jsx](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/components/FloatingNav.jsx):** Sleek vertical sidebar layout with responsive mobile bottom tab switcher.
*   **[AIAssistant.jsx](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/components/AIAssistant.jsx):** Right-aligned chat panel drawer with typing indicator, dynamic greeting queries, and suggested prompts.
*   **[Landing.jsx](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/pages/Landing.jsx):** Startup homepage ("Shop Smarter. Spend Better.") with floating feature showcases and interactive BOGO pricing split-tester card.
*   **[Dashboard.jsx](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/pages/Dashboard.jsx):** Workspace console containing stats metrics (savings, impulse spent), active session alerts, and glowing budget accuracy circle.
*   **[Planner.jsx](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/pages/Planner.jsx):** List creator mapping items, target budgets, quantities, and categories to backend persistence.
*   **[Comparison.jsx](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/pages/Comparison.jsx):** Brand option comparator table and Combo Optimizer panel.
*   **[LiveMonitor.jsx](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/pages/LiveMonitor.jsx):** Real-time shopping checklists, cart logging, impulse alerts, and budget limits warning indicators.
*   **[Analytics.jsx](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/pages/Analytics.jsx):** Custom SVG area charts plotting monthly savings trends, and horizontal category spend statistics.
*   **[History.jsx](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/pages/History.jsx):** Previous runs list with filters, query parameters search, and detailed receipt recap popup modals.
*   **[Settings.jsx](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/pages/Settings.jsx):** Nickname changes, ceiling parameters, and developer controls to reseed tables.

---

## Verification Results

### 1. Database Seeder
Successfully initialized and prefilled database with historical data.
```powershell
python C:\Users\Anujith\.gemini\antigravity\scratch\smart-shopper\backend\seed_db.py
# Output: Database successfully seeded with demo history.
```

### 2. Frontend Production Build Compilation
Compiled under Vite and TailwindCSS v3 successfully:
```powershell
npm run build
# Output:
# dist/index.html                   0.46 kB
# dist/assets/index-CAtI4TAm.css   34.60 kB
# dist/assets/index-Bgl0d11k.js   384.46 kB
# built in 2.75s
```

---

## Instructions to Run Locally

To spin up the services on your system, please execute the following two commands in separate terminal sessions:

### 1. Start the FastAPI Backend
```powershell
# Open terminal inside: C:\Users\Anujith\.gemini\antigravity\scratch\smart-shopper\backend
$env:PATH = "C:\Users\Anujith\.gemini\antigravity\scratch\node;" + $env:PATH
python -m uvicorn app.main:app --reload --port 8000
```
*API endpoints will be served at:* [http://localhost:8000](http://localhost:8000)

### 2. Start the Vite Frontend Dev Server
```powershell
# Open terminal inside: C:\Users\Anujith\.gemini\antigravity\scratch\smart-shopper\frontend
$env:PATH = "C:\Users\Anujith\.gemini\antigravity\scratch\node;" + $env:PATH
npm run dev
```
*Web dashboard will be served at:* [http://localhost:5173](http://localhost:5173)
