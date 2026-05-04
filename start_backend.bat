@echo off
echo Starting Yoga Pose Correction Backend...
cd backend
call venv\Scripts\activate
echo.
echo Backend will run on: http://localhost:8000
echo Press Ctrl+C to stop the server
echo.
uvicorn main:app --reload --host 0.0.0.0 --port 8000
