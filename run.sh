#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}═══════════════════════════════════════════════${NC}"
echo -e "${GREEN}    YOUSEF Bot - Complete Startup Script${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════${NC}\n"

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo -e "${RED}❌ Python 3 is not installed${NC}"
    exit 1
fi

echo -e "${GREEN}✓ Python 3 found${NC}"

# Create virtual environment if it doesn't exist
if [ ! -d "venv" ]; then
    echo -e "${YELLOW}Creating virtual environment...${NC}"
    python3 -m venv venv
fi

# Activate virtual environment
echo -e "${YELLOW}Activating virtual environment...${NC}"
source venv/bin/activate

# Install requirements
echo -e "${YELLOW}Installing requirements...${NC}"
pip install --upgrade pip
pip install -r requirements.txt
pip install -r backend/requirements.txt

echo -e "${GREEN}✓ Dependencies installed${NC}\n"

# Start backend in background
echo -e "${YELLOW}Starting Backend API...${NC}"
cd backend
python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000 > ../backend.log 2>&1 &
BACKEND_PID=$!
echo -e "${GREEN}✓ Backend running (PID: $BACKEND_PID)${NC}"
echo -e "${GREEN}  📊 API: http://localhost:8000${NC}"
echo -e "${GREEN}  📚 Swagger Docs: http://localhost:8000/docs${NC}"
cd ..

sleep 3

# Start bot
echo -e "${YELLOW}Starting Telegram Bot...${NC}"
python main.py > bot.log 2>&1 &
BOT_PID=$!
echo -e "${GREEN}✓ Bot running (PID: $BOT_PID)${NC}\n"

echo -e "${GREEN}═══════════════════════════════════════════════${NC}"
echo -e "${GREEN}    🚀 YOUSEF Bot is running!${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════${NC}\n"

echo -e "${YELLOW}Log files:${NC}"
echo -e "  - Backend: backend.log"
echo -e "  - Bot: bot.log\n"

echo -e "${YELLOW}To stop the application:${NC}"
echo -e "  kill $BACKEND_PID $BOT_PID\n"

# Keep script running
echo -e "${GREEN}Monitoring services...${NC}"
while true; do
    sleep 10
    if ! kill -0 $BACKEND_PID 2>/dev/null; then
        echo -e "${RED}❌ Backend crashed!${NC}"
    fi
    if ! kill -0 $BOT_PID 2>/dev/null; then
        echo -e "${RED}❌ Bot crashed!${NC}"
    fi
done
