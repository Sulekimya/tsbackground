# 🥬 Food Price Predictor — Kenya

Full-stack food price prediction system for Kenya with a separate frontend and backend.

```
anotherone/
├── frontend/               ← Static HTML/CSS/JS (no server needed)
│   ├── index.html          ← Main prediction page
│   ├── admin.html          ← Admin dashboard
│   ├── css/
│   │   ├── style.css       ← Public site styles (green & white)
│   │   └── admin.css       ← Admin dashboard styles (black, green & red)
│   └── js/
│       ├── data.js         ← Counties, sub-counties, food categories
│       ├── app.js          ← Prediction logic, API calls, charts
│       └── admin.js        ← Dashboard login, charts, log viewer
│
├── backend/                ← Python Flask API
│   ├── app.py              ← Main Flask app & prediction engine
│   ├── requirements.txt    ← Flask, flask-cors, gunicorn
│   ├── Procfile            ← For Render/Heroku
│   ├── render.yaml         ← Render.com auto-deploy config
│   ├── logs/               ← Daily rotating log files (auto-created)
│   └── data/               ← Place your CSV datasets here
│
└── deploy.sh               ← One-command GitHub push script
```

---

## 🚀 Run Locally

### Backend
```bash
cd backend
pip install flask flask-cors
python app.py
# API runs at http://127.0.0.1:5000
```

### Frontend
```bash
# Just open in browser — no server needed!
# Windows: double-click frontend/index.html
# Or open: file:///C:/Users/hp/OneDrive/Desktop/anotherone/frontend/index.html

# For live reload (optional):
cd frontend
python -m http.server 3000
# Open http://localhost:3000
```

---

## 🌐 Deploy

### Push to GitHub
```bash
# From the anotherone/ folder:
bash deploy.sh
```

### Backend → Render.com (free)
1. render.com → New Web Service → Connect `foodpredictor-backend`
2. Auto-detects `render.yaml` → Deploy

### Frontend → Netlify (free)
1. app.netlify.com → Add site → Import from Git → `foodpredictor-frontend`
2. Deploy

### Connect them
After deploying backend, update `frontend/js/app.js` line 4:
```js
: 'https://YOUR-APP.onrender.com'
```

---

## 🔐 Admin Dashboard

- URL: `frontend/admin.html`
- Username: `admin`
- Password: `Admin@2024!`

---

## 📊 Prediction Model

```
Price = BASE × County Multiplier × Seasonal Factor × Inflation (7.2%/yr since 2020) × ±2% noise
```
# tsbackground
# tsfrontend
