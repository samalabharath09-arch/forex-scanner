# NEXUS — ICT/SMC 5-Pillar Scanner
## NSE (Indian Stocks) + Forex — Unified App

### What it does
- Scans **30 NSE stocks + 15 Forex pairs** every 60 seconds
- Checks **all 5 ICT/SMC strategies** on every asset:
  1. **RRP** — RBI Reverse Repo / Central Bank Rate
  2. **TRP** — Treasury Rate Premium / Carry Trade spread
  3. **Order Block** — HTF (daily) + LTF (15m) demand zones
  4. **FVG + Market Structure + Liquidity** — fair value gaps, BOS, liquidity sweeps
  5. **Institutional Order Flow** — volume, IO score, news sentiment
- **All trade levels calculated from LIVE price** — entry, stop, targets never stale
- **Capital manager** — enter your ₹ and $ capital, get exact shares/lots, risk amount, profit targets
- **Real-time news** from Google News, with per-asset sentiment
- **Browser notifications** when all 5 conditions fire
- **BUY / SELL / WAIT** direction on every asset

---

### How to run

**Windows:** double-click `start.bat`

**Mac / Linux:**
```bash
chmod +x start.sh
./start.sh
```

Open **http://localhost:5173** in your browser.

---

### Requirements
- Node.js v18+ from https://nodejs.org

---

### How to use
1. Open the app
2. Enter your **₹ capital** (NSE) and **$ capital** (Forex) at the top
3. Click **Auto** (already on by default) — scans every 60s
4. Click **Enable notifications** (bell icon) for phone alerts
5. When a **SIGNAL** fires — the card glows green and shows:
   - Exact entry price (live)
   - Stop loss level
   - Target 1, Target 2, Target 3
   - HTF Order Block zone
   - LTF Order Block zone
   - FVG zone
   - Liquidity levels
   - Exact shares / lots based on your capital
   - Max loss in ₹ or $
   - Profit at each target

---

### File structure
```
nexus-scanner/
├── server/index.js     ← Backend: price fetching, 5-pillar engine, news
├── client/src/App.jsx  ← Frontend: unified UI
├── start.bat           ← Windows start
├── start.sh            ← Mac/Linux start
└── README.md
```

---

*Data from Yahoo Finance (free, ~15s delay). Not SEBI-registered or financial advice. All trades carry risk.*
