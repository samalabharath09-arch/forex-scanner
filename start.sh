#!/bin/bash
echo ""
echo "╔══════════════════════════════════════════════════════╗"
echo "║   NEXUS — ICT Scanner  NSE + Forex                   ║"
echo "║   5 Pillars: RRP · TRP · OB · FVG/MS · IOF          ║"
echo "╚══════════════════════════════════════════════════════╝"
echo ""

if ! command -v node &>/dev/null; then
  echo "Node.js not found. Download from https://nodejs.org"
  exit 1
fi

echo "Installing dependencies..."
cd server && npm install --silent && cd ..
cd client && npm install --silent && cd ..

echo ""
echo "Backend  → http://localhost:3001"
echo "Frontend → http://localhost:5173"
echo ""
echo "Open http://localhost:5173 in your browser"
echo "Press Ctrl+C to stop"
echo ""

node server/index.js &
SERVER_PID=$!
sleep 3
cd client && npx vite --port 5173
kill $SERVER_PID 2>/dev/null
