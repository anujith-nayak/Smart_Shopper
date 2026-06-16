# Smart Shopper

Smart Shopper is an AI-powered shopping intelligence app for planning purchases, comparing deals, tracking live shopping spend, and reviewing shopping analytics.

Built with React + Vite on the frontend and FastAPI + SQLite on the backend.

## Quick Start

### Requirements

- Node.js 18+
- Python 3.10+
- Git

### One-Click Windows Start

Double-click `start.bat` from the project root. It installs dependencies and starts both servers.

### Manual Start

Backend:

```bash
cd backend
pip install -r requirements.txt
python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

Frontend:

```bash
cd frontend
npm install
npm run dev
```

Open `http://localhost:5173`.

| Service | URL |
| --- | --- |
| Frontend | `http://localhost:5173` |
| Backend API | `http://localhost:8000` |
| API Docs | `http://localhost:8000/docs` |

## Environment Variables

Copy the example files before configuring deployments:

```bash
cp frontend/.env.example frontend/.env
cp backend/.env.example backend/.env
```

Frontend:

```env
VITE_API_URL=http://localhost:8000
```

Backend:

```env
DATABASE_URL=sqlite:///./shopping.db
ALLOWED_ORIGINS=http://localhost:5173
```

For production, set `VITE_API_URL` to your deployed backend URL and set `ALLOWED_ORIGINS` to your deployed frontend URL.

## Useful Commands

From the project root:

```bash
npm run install:all
npm run dev:frontend
npm run build
npm run preview
npm run lint
```

Backend commands still run from `backend/`:

```bash
pip install -r requirements.txt
python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

## Deploy

### Option 1: Render Blueprint

This repo includes `render.yaml`, so Render can create both services from the repository.

1. Push this project to GitHub.
2. In Render, choose **New > Blueprint**.
3. Connect the GitHub repository.
4. Set these environment variables:
   - Frontend service: `VITE_API_URL=https://your-backend-service.onrender.com`
   - Backend service: `ALLOWED_ORIGINS=https://your-frontend-service.onrender.com`
5. Deploy both services.

### Option 2: Vercel or Netlify Frontend + Render Backend

Deploy backend from `backend/`:

```bash
pip install -r requirements.txt
python -m uvicorn app.main:app --host 0.0.0.0 --port $PORT
```

Deploy frontend from `frontend/`:

```bash
npm ci
npm run build
```

Use `frontend/dist` as the publish directory and set `VITE_API_URL` to the backend URL.

## Upload to GitHub

If this is already connected to your GitHub repo:

```bash
git add .
git commit -m "Prepare project for deployment"
git push origin main
```

Or run `push.bat` on Windows.

If you are creating a new GitHub repo:

```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/Smart_Shopper.git
git push -u origin main
```

## Project Structure

```text
Smart_Shopper/
├── backend/
│   ├── app/
│   ├── requirements.txt
│   ├── Procfile
│   └── runtime.txt
├── frontend/
│   ├── src/
│   ├── package.json
│   └── vite.config.js
├── render.yaml
├── package.json
├── start.bat
├── build.bat
└── README.md
```

## Tech Stack

- Frontend: React, Vite, Tailwind CSS, Framer Motion, Lucide React
- Backend: FastAPI, SQLAlchemy, Pydantic
- Database: SQLite by default, configurable with `DATABASE_URL`
