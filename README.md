# Smart Shopper

> **Shop Smarter. Spend Better.**

Smart Shopper is an AI-powered shopping intelligence platform that helps users plan purchases, compare products, identify the best-value deals, track spending in real time, and understand shopping behavior through actionable insights.

Built with **React + Vite (frontend)** and **FastAPI + Python (backend)**.

---

## 🚀 Quick Start (Local Development)

### Prerequisites

- **Node.js** v18+
- **Python** 3.10+
- **pip** (Python package manager)

### One-Click Start

Just double-click `start.bat` — it installs everything and launches both servers.

Or run manually:

```bash
# Backend
cd backend
pip install -r requirements.txt
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

# Frontend (separate terminal)
cd frontend
npm install
npm run dev
```

Then open **http://localhost:5173** in your browser.

| Service        | URL                          |
| -------------- | ---------------------------- |
| Frontend (dev) | http://localhost:5173        |
| Backend API    | http://localhost:8000        |
| API Docs       | http://localhost:8000/docs   |

---

## 🏗️ Project Structure

```
Smart_Shopper/
├── backend/              # FastAPI backend
│   ├── app/
│   │   ├── main.py       # API routes & server
│   │   ├── database.py   # SQLite + SQLAlchemy setup
│   │   ├── models.py     # DB models
│   │   ├── schemas.py    # Pydantic schemas
│   │   ├── crud.py       # Database operations
│   │   └── ai_engine.py  # AI analysis engine
│   └── requirements.txt
├── frontend/             # React + Vite frontend
│   ├── src/
│   │   ├── pages/        # Page components
│   │   ├── components/   # Reusable components
│   │   ├── App.jsx
│   │   └── main.jsx
│   ├── index.html
│   ├── vite.config.js
│   └── package.json
├── start.bat             # One-click dev launch
├── build.bat             # Production build
└── README.md
```

---

## 🔨 Production Build

Run `build.bat` (or manually):

```bash
cd frontend
npm install
npm run build    # Outputs to frontend/dist/
```

The built frontend (`frontend/dist/`) can be deployed to any static host (Netlify, Vercel, GitHub Pages, etc.).

For the backend:

```bash
cd backend
pip install -r requirements.txt
uvicorn app.main:app --host 0.0.0.0 --port 8000
```

---

## 🐳 Deployment Options

### Option 1: Simple (Manual)

1. **Frontend**: Run `npm run build` in `frontend/`, then deploy the `dist/` folder to Netlify, Vercel, or GitHub Pages.
2. **Backend**: Deploy `backend/` to Render, Railway, or a VPS running `uvicorn`.

### Option 2: Full Stack (Render / Railway)

Both Render and Railway support monorepos. Point the build command to `frontend` and the run command to `backend`.

### Option 3: Docker (Coming Soon)

A `Dockerfile` and `docker-compose.yml` will be added in a future update.

---

## 📦 Git & GitHub

This repo is already connected to:

```
origin  https://github.com/anujith-nayak/Smart_Shopper.git
```

### Push to GitHub

```bash
git add .
git commit -m "Your commit message"
git push origin main
```

Or double-click `push.bat` to automate: add, commit, and push in one step.

---

## 🧠 Core Features

| Feature                 | Description                                          |
| ----------------------- | ---------------------------------------------------- |
| Smart Shopping Planner  | Plan trips, set budgets, track items                 |
| Product Comparison      | Compare price, quantity, offers, unit cost           |
| Combo Optimizer         | Is the combo pack actually cheaper?                  |
| Live Shopping Monitor   | Track spending in real-time during shopping          |
| AI Insights Dashboard   | Spending breakdowns, savings trends, impulse alerts  |
| Shopping History        | Complete shopping records with search & filter       |
| AI Shopping Assistant   | AI-powered recommendations & deal analysis           |

---

## 🛠️ Tech Stack

| Layer      | Technology                      |
| ---------- | ------------------------------- |
| Frontend   | React, Vite, TailwindCSS, Framer Motion, Lucide Icons |
| Backend    | FastAPI, Python, SQLAlchemy     |
| Database   | SQLite (file-based)             |

---

## ✨ Design

Dark futuristic interface with glassmorphism UI, smooth animations, and AI-first experience. Inspired by Apple, Linear, Notion AI, and modern FinTech platforms.

---

## 👤 Author

**Anujith S Nayak**

Computer Science Engineering Student — building intelligent products combining AI, data analysis, and modern UX.

---

## 📄 License

MIT
