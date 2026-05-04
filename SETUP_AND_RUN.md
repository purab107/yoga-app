# Yoga App - Setup and Run Guide

This folder contains all the necessary files to run the Flutter mobile app with the backend API.

## 📁 Folder Structure

```
yoga_app_code/
├── flutter_app/          # Flutter mobile application (uses backend API)
├── backend/              # FastAPI backend server
├── model_prep/          
│   └── yoga_savedmodel/ # TensorFlow ML model (required by backend)
├── start_backend.bat    # Helper script to start backend server
├── README.md            # General project documentation
└── HOW_TO_RUN.txt       # Running instructions
```

## 🚀 How to Run

### 1. Start the Backend Server

**Option A - Using the batch file:**
```bash
start_backend.bat
```

**Option B - Manual:**
```bash
cd backend
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

Backend will run on: `http://localhost:8000`

### 2. Run the Flutter App

```bash
cd flutter_app
flutter pub get
flutter run
```

Select your target device (Android emulator, iOS simulator, or physical device).

## 📋 Prerequisites

- **Python 3.9+** (for backend)
- **Flutter SDK** (for mobile app)
- **Android Studio** or **Xcode** (for mobile app development)

## 🔧 Configuration

Make sure the Flutter app is configured to point to your backend API:
- Check `flutter_app/lib/config/` for API endpoint configuration
- Default should be `http://localhost:8000` for local development

## ✅ What's Included

- ✓ Flutter app source code
- ✓ Backend API server
- ✓ ML model for pose analysis
- ✓ All required dependencies (pubspec.yaml, requirements.txt)
- ✓ Helper scripts and documentation

## ❌ What's NOT Included

- ✗ Flutter SDK (install separately from flutter.dev)
- ✗ Python (install separately)
- ✗ Offline version of the app
- ✗ Web frontend (HTML/JS version)
- ✗ Model conversion scripts (not needed for running)

---

**Note:** This is the API-based version that requires both the backend server and Flutter app to be running.
