# Implementation Plan - Smart Shopper

Smart Shopper is an intelligent shopping assistant that helps users plan purchases, compare prices/offers, optimize combos, track live spending, analyze impulse buying, and review savings trends. This plan details the architectural and implementation strategy to build a premium, futuristic dark-themed web application with React (Vite + TailwindCSS + Framer Motion) and FastAPI (Python + SQLite).

## User Review Required

> [!IMPORTANT]
> **Tech Stack & Startup Aesthetics**
> - **Visual Theme:** Futuristic dark UI (`#080810` base) with glassmorphism cards, glowing gradients, cyan/purple/neon highlights, and smooth micro-interactions.
> - **Sandbox Bypass:** Setting up Vite and FastAPI will require installing npm packages and Python dependencies, which needs terminal sandbox bypass for command execution.
> - **Mock AI Engine:** An intelligent rule-based helper (with NLP-like responses and heuristics) will simulate the AI assistant to provide instantaneous, smart suggestions without requiring external OpenAI/Gemini API keys, making it 100% self-contained and run offline.

## Open Questions

> [!NOTE]
> 1. **Currency/Locale:** The prompt references rupees (₹). We will use ₹ as the default currency. Do you want multi-currency support? (We will default to ₹ with generic unit normalization).
> 2. **AI Engine Integration:** Since the application runs in a sandboxed local environment without direct internet/API keys, would you prefer the AI assistant to use a local rules engine that generates high-fidelity, contextual shopping insights (e.g., detecting fake BOGO deals, calculating unit values, recommending combo splits) rather than standard LLM calls? *Proposed: Yes, we will write a highly customized mock AI reasoning module in the backend to ensure fast and deterministic suggestions.*

---

## Proposed Changes

We will create a root project folder at `C:\Users\Anujith\.gemini\antigravity\scratch\smart-shopper`.
Inside this folder, we will structure the project into `backend` and `frontend`.

### Backend: FastAPI + SQLite

We will build a modular FastAPI application using SQLite for data persistence.

```
backend/
├── app/
│   ├── __init__.py
│   ├── main.py          # FastAPI application entrypoint
│   ├── database.py      # SQLite connection and session setup
│   ├── models.py        # SQLAlchemy models
│   ├── schemas.py       # Pydantic validation schemas
│   ├── crud.py          # Create, read, update, delete operations
│   └── ai_engine.py     # Rule-based intelligent assistant & savings analyzer
├── requirements.txt     # Python requirements
└── shopping.db          # SQLite Database
```

#### [NEW] [database.py](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/backend/app/database.py)
Sets up SQLAlchemy engine, SessionLocal, and Base.

#### [NEW] [models.py](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/backend/app/models.py)
Defines Database tables:
- `ShoppingSession`: id, name, budget, actual_spent, savings, status (planned, active, completed), created_at
- `SessionItem`: id, session_id, name, planned_quantity, planned_unit, category, is_purchased, planned_price, actual_price, is_unplanned
- `ProductOption`: id, session_item_id, name, brand, price, quantity, unit, offer_type, effective_price, ranking, label
- `ComboPack`: id, name, price, is_active
- `ComboItem`: id, combo_id, name, quantity, unit

#### [NEW] [ai_engine.py](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/backend/app/ai_engine.py)
Logic to:
- Normalize weights/volumes (e.g., converting g to kg, ml to L).
- Calculate effective unit price depending on offer type:
  - *Normal:* price / quantity
  - *BOGO (Buy 1 Get 1):* price / (2 * quantity)
  - *Combo Pack:* total price / sum of normalized components
  - *Discounted:* (price * (1 - discount)) / quantity
- Rank items, detect misleading marketing tricks (e.g., where a larger pack is actually more expensive per gram than two smaller packs), and write helpful explanations.
- Analyze impulse buying triggers and create high-fidelity recommendations.

#### [NEW] [main.py](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/backend/app/main.py)
APIs for:
- Session CRUD (Create, list, update status, complete)
- Session Item CRUD (Add items, toggle purchase status, add unplanned items)
- Product Option CRUD (Add options, calculate rankings, compare options)
- Analytics Dashboard Stats (Aggregate budget vs actual, impulse buys, savings, category distribution, budget accuracy score)
- AI Assistant Panel Endpoint (Contextual suggestions depending on active session state)

---

### Frontend: React + Vite + TailwindCSS + Framer Motion

The frontend will use a sleek dark-themed dashboard. We will write custom premium CSS for glowing background grids, glassmorphism cards, and floating components.

```
frontend/
├── index.html
├── package.json
├── vite.config.js
├── tailwind.config.js
├── postcss.config.js
└── src/
    ├── main.jsx
    ├── index.css          # Custom neon gradients & glassmorphism
    ├── App.jsx            # Main Router & Floating Navigation
    ├── components/
    │   ├── FloatingNav.jsx # Futuristic top/side navigation bar
    │   ├── GlassCard.jsx  # Premium glowing card container
    │   ├── AIAssistant.jsx# Slide-out AI floating chat panel
    │   └── ui/            # High-fidelity custom widgets (charts, progress rings)
    └── pages/
        ├── Landing.jsx    # "Shop Smarter. Spend Better." hero landing page
        ├── Dashboard.jsx  # Control center, stats, visual widgets
        ├── Planner.jsx    # Session setup & planning items
        ├── Comparison.jsx # Product comparison & Combo optimizer tool
        ├── LiveMonitor.jsx# Interactive active-session shopping monitor
        ├── Analytics.jsx  # Spending insights, savings trends, interactive charts
        └── History.jsx    # Previous sessions list, search & filters
```

#### [NEW] [index.css](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/index.css)
Declares the premium visual design tokens:
- Glowing purple-blue-cyan gradients (`bg-gradient-to-br from-indigo-950 via-slate-950 to-cyan-950`)
- Glassmorphism shadows and border glow effects (`backdrop-blur-md bg-white/5 border border-white/10`)
- Pulse animations for AI interactions and best-deal badges.

#### [NEW] [AIAssistant.jsx](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/components/AIAssistant.jsx)
Floating sidebar containing a luxury AI chat interface. Features:
- Automatic context-aware updates (suggests actions based on the current page).
- Chat box to type custom queries (e.g., "Is 500g for 120 better than 1kg for 250 with BOGO?").
- Dynamic loading states with micro-animations.

#### [NEW] [Landing.jsx](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/pages/Landing.jsx)
Luxury landing page with:
- Huge glowing hero text: "Shop Smarter. Spend Better."
- Moving ambient gradients.
- Interactive showcase of cards floating on hover.
- Quick interactive demo: user can click a BOGO vs Normal button to see real-time price calculations with animations.

#### [NEW] [Dashboard.jsx](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/pages/Dashboard.jsx)
Intelligent workspace summary containing:
- Budget Accuracy Ring (interactive SVG canvas with glow).
- Savings scorecard (comparing standard costs to actual deals obtained).
- Quick launch button for starting a new Shopping Session.
- Active AI Insight items (e.g., "Your snack budget has been exceeded in 3 out of 4 sessions").

#### [NEW] [Planner.jsx](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/pages/Planner.jsx)
Sleek form to create shopping lists. Add planned items, categories, quantities, and target budgets.

#### [NEW] [Comparison.jsx](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/pages/Comparison.jsx)
Price comparison center. Users add brand options for items and view a comparison matrix. Highlights best value, "Smart Buy", and "Overpriced" products. Features the **Combo Optimizer** which compares a pre-packed bundle vs buying items individually.

#### [NEW] [LiveMonitor.jsx](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/pages/LiveMonitor.jsx)
A high-stakes shopping mode interface.
- Items are listed as checkboxes.
- Toggling items prompts input for actual price/quantity.
- Tracks impulse purchases dynamically.
- Shows alerts (e.g., "⚠️ Impulse purchases total is ₹450! Consider removing 1 item to stay on target").

#### [NEW] [Analytics.jsx](file:///C:/Users/Anujith/.gemini/antigravity/scratch/smart-shopper/frontend/src/pages/Analytics.jsx)
Framer motion-based responsive diagrams representing spending breakdowns, category distributions, and monthly savings.

---

## Verification Plan

### Automated & Manual Verification

1. **Backend Integration Tests:**
   - Execute FastAPI tests for pricing calculations and normalization.
   - Run python scripts to test the SQLite model migrations.

2. **Frontend UI Walkthrough:**
   - Start the Vite app local dev server and open in browser.
   - Validate landing page, navigation links, and responsiveness.
   - Run a mock shopping session from planning, comparing, monitoring, and final completion.
   - Verify that impulse alert triggers are activated correctly.
   - Inspect glassmorphism animations and visual assets.

3. **Workspace Configuration:**
   - Recommend setting `C:\Users\Anujith\.gemini\antigravity\scratch\smart-shopper` as the active workspace once created.
