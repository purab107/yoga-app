# Commands Reference - Yoga App

Complete reference of all commands needed to run, build, and manage the Yoga App.

---

## 📋 Table of Contents

1. [Backend Commands](#backend-commands)
2. [Flutter Commands](#flutter-commands)
3. [Network Commands](#network-commands)
4. [Troubleshooting Commands](#troubleshooting-commands)
5. [Build Commands](#build-commands)
6. [Development Commands](#development-commands)

---

## 🐍 Backend Commands

### Initial Setup

```bash
# Navigate to backend directory
cd d:\yoga_app_code\backend

# Create virtual environment
python -m venv venv

# Activate virtual environment (Windows)
venv\Scripts\activate

# Activate virtual environment (macOS/Linux)
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Upgrade pip (optional)
python -m pip install --upgrade pip
```

### Running Backend

```bash
# Start backend server (development mode with auto-reload)
uvicorn main:app --reload --host 0.0.0.0 --port 8000

# Start backend server (production mode)
uvicorn main:app --host 0.0.0.0 --port 8000 --workers 4

# Start on different port
uvicorn main:app --reload --host 0.0.0.0 --port 8080

# Run with Python directly
python main.py

# Windows batch script
cd d:\yoga_app_code
start_backend.bat
```

### Backend Management

```bash
# Check Python version
python --version

# Check pip version
pip --version

# List installed packages
pip list

# Update a specific package
pip install --upgrade package-name

# Deactivate virtual environment
deactivate

# Delete virtual environment (if needed)
# Windows:
rmdir /s venv
# macOS/Linux:
rm -rf venv

# Reinstall all dependencies
pip install -r requirements.txt --force-reinstall
```

### Backend Testing

```bash
# Test backend endpoint (from command line)
curl http://localhost:8000

# Test with PowerShell
Invoke-WebRequest -Uri http://localhost:8000

# Check if backend is running (Windows)
netstat -ano | findstr :8000

# Check if backend is running (macOS/Linux)
lsof -i :8000
```

---

## 📱 Flutter Commands

### Initial Setup

```bash
# Navigate to Flutter app directory
cd d:\yoga_app_code\flutter_app

# Check Flutter installation
flutter doctor

# Get detailed Flutter information
flutter doctor -v

# Install dependencies
flutter pub get

# Update dependencies
flutter pub upgrade

# Clean build files
flutter clean
```

### Running Flutter App

```bash
# List available devices
flutter devices

# Run on default device
flutter run

# Run on specific device
flutter run -d device-id

# Run on Chrome (web)
flutter run -d chrome

# Run on Android emulator
flutter run -d emulator-5554

# Run in release mode (optimized)
flutter run --release

# Run in profile mode (performance analysis)
flutter run --profile

# Run with verbose output
flutter run -v
```

### During Flutter Run (Hot Reload)

While the app is running, press these keys in the terminal:

```
r - Hot reload (fast refresh)
R - Hot restart (full restart)
p - Toggle performance overlay
o - Toggle iOS/Android platform
q - Quit
h - Help (show all commands)
c - Clear screen
```

### Flutter Development

```bash
# Analyze code for issues
flutter analyze

# Format code
flutter format .

# Run tests
flutter test

# Generate code (if using code generation)
flutter pub run build_runner build

# Generate code (watch mode)
flutter pub run build_runner watch

# Check for outdated packages
flutter pub outdated
```

---

## 🌐 Network Commands

### Get IP Address

```bash
# Windows - Get all network info
ipconfig

# Windows - Get IPv4 only
ipconfig | findstr IPv4

# macOS - WiFi IP
ipconfig getifaddr en0

# macOS - Ethernet IP
ipconfig getifaddr en1

# macOS/Linux - All IPs
ifconfig

# Linux - Simple IP
hostname -I

# Linux - Detailed IP
ip addr show
```

### Check Port Availability

```bash
# Windows - Check if port 8000 is in use
netstat -ano | findstr :8000

# Windows - Check all listening ports
netstat -ano | findstr LISTENING

# macOS/Linux - Check port 8000
lsof -i :8000

# macOS/Linux - Check all listening ports
netstat -an | grep LISTEN
```

### Test Backend Connection

```bash
# Test from command line (Windows PowerShell)
Invoke-WebRequest -Uri http://localhost:8000

# Test from command line (curl - all platforms)
curl http://localhost:8000

# Test from local IP
curl http://192.168.1.100:8000

# Test analyze endpoint
curl -X POST http://localhost:8000/analyze-pose
```

---

## 🔧 Troubleshooting Commands

### Python/Backend Issues

```bash
# Check if Python is in PATH
where python          # Windows
which python          # macOS/Linux

# Check Python executable location
python -c "import sys; print(sys.executable)"

# Check if pip is working
pip --version

# Check installed TensorFlow
python -c "import tensorflow as tf; print(tf.__version__)"

# Test if backend script has syntax errors
python -m py_compile main.py

# Check for missing imports
python main.py
```

### Flutter Issues

```bash
# Check Flutter doctor for issues
flutter doctor

# Fix Flutter dependencies
flutter pub get

# Clean and rebuild
flutter clean
flutter pub get
flutter run

# Check Dart version
dart --version

# Check Flutter channel
flutter channel

# Switch to stable channel
flutter channel stable
flutter upgrade

# Clear Flutter cache
flutter clean
```

### Android Issues

```bash
# List Android devices
adb devices

# Start Android emulator
emulator -list-avds                    # List available AVDs
emulator -avd Pixel_5_API_30          # Start specific AVD

# Check Android SDK path
flutter config --android-sdk

# Accept Android licenses
flutter doctor --android-licenses

# Kill ADB server and restart
adb kill-server
adb start-server
```

### iOS Issues (macOS only)

```bash
# List iOS simulators
xcrun simctl list devices

# Boot a simulator
xcrun simctl boot "iPhone 14"

# Open Simulator app
open -a Simulator

# Install CocoaPods
sudo gem install cocoapods

# Install pods for Flutter project
cd ios
pod install
cd ..
```

---

## 🏗️ Build Commands

### Build Flutter App

```bash
# Build APK (Android)
flutter build apk

# Build split APKs (smaller size)
flutter build apk --split-per-abi

# Build App Bundle (for Play Store)
flutter build appbundle

# Build iOS (macOS only)
flutter build ios

# Build for web
flutter build web

# Build for Windows
flutter build windows

# Build for macOS
flutter build macos

# Build for Linux
flutter build linux
```

### Build Configurations

```bash
# Build in release mode (default)
flutter build apk --release

# Build in debug mode
flutter build apk --debug

# Build with specific target
flutter build apk --target lib/main_production.dart

# Build with tree-shake-icons (reduce size)
flutter build apk --tree-shake-icons
```

---

## 💻 Development Commands

### Create New Screens/Components

```bash
# Create new Dart file
# (Create manually in lib/screens/ or lib/widgets/)

# Run code generation
flutter pub run build_runner build --delete-conflicting-outputs
```

### Package Management

```bash
# Add a new package
flutter pub add package_name

# Add dev dependency
flutter pub add --dev package_name

# Remove a package
flutter pub remove package_name

# Show dependency tree
flutter pub deps

# Check for outdated packages
flutter pub outdated

# Upgrade all packages
flutter pub upgrade
```

### Git Commands (Version Control)

```bash
# Initialize git (if not already)
git init

# Check status
git status

# Add all files
git add .

# Commit changes
git commit -m "Your message"

# Create .gitignore (recommended)
# Add these lines to .gitignore:
echo "venv/" >> .gitignore
echo "backend/venv/" >> .gitignore
echo "backend/__pycache__/" >> .gitignore
echo "flutter_app/build/" >> .gitignore
echo "flutter_app/.dart_tool/" >> .gitignore
```

---

## 🔥 Quick Command Cheat Sheet

### First Time Setup (Run Once):

```bash
# Backend
cd d:\yoga_app_code\backend
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt

# Flutter
cd d:\yoga_app_code\flutter_app
flutter pub get
```

### Every Time You Run (Two Terminals):

```bash
# Terminal 1: Backend
cd d:\yoga_app_code\backend
venv\Scripts\activate
uvicorn main:app --reload --host 0.0.0.0 --port 8000

# Terminal 2: Flutter
cd d:\yoga_app_code\flutter_app
flutter run
```

### Quick Checks:

```bash
# Get IP
ipconfig

# Test backend
curl http://localhost:8000

# Check Flutter
flutter doctor

# List devices
flutter devices
```

---

## 🎯 Production Deployment Commands

### Backend (Using Gunicorn)

```bash
# Install gunicorn
pip install gunicorn

# Run with gunicorn
gunicorn main:app -w 4 -k uvicorn.workers.UvicornWorker --bind 0.0.0.0:8000

# Run in background (Linux)
nohup gunicorn main:app -w 4 -k uvicorn.workers.UvicornWorker --bind 0.0.0.0:8000 &
```

### Flutter App Release Build

```bash
# Android - Generate signed APK
flutter build apk --release

# Android - Generate App Bundle
flutter build appbundle --release

# iOS - Build for App Store
flutter build ipa --release

# The output will be in:
# Android: build/app/outputs/flutter-apk/app-release.apk
# iOS: build/ios/ipa/
```

---

## 📱 Device-Specific Commands

### Android Emulator

```bash
# Create new AVD (from Android Studio)
# Or use command line:
avdmanager create avd -n MyEmulator -k "system-images;android-30;google_apis;x86_64"

# List AVDs
emulator -list-avds

# Start emulator
emulator -avd MyEmulator

# Start emulator with specific parameters
emulator -avd MyEmulator -netdelay none -netspeed full
```

### Physical Device (Android)

```bash
# Enable USB debugging on phone first, then:

# Check if device is connected
adb devices

# Install APK manually
adb install build/app/outputs/flutter-apk/app-release.apk

# Clear app data
adb shell pm clear com.example.yoga_app

# View device logs
adb logcat

# Screen mirror (with scrcpy)
scrcpy
```

---

## 🆘 Emergency Commands

### Kill Processes

```bash
# Kill Flutter process (if stuck)
# Press Ctrl+C in terminal

# Kill Python process (Windows)
taskkill /F /IM python.exe

# Kill by port (Windows)
netstat -ano | findstr :8000
taskkill /F /PID <PID>

# Kill by port (macOS/Linux)
kill $(lsof -t -i:8000)

# Kill all Python processes (macOS/Linux)
killall python
```

### Reset Everything

```bash
# Backend reset
cd backend
deactivate
rmdir /s venv
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt

# Flutter reset
cd flutter_app
flutter clean
flutter pub get
flutter doctor
```

---

## 💡 Pro Tips

### Create Aliases (Save Time)

**Windows PowerShell Profile:**
```powershell
# Edit: notepad $PROFILE

function Start-YogaBackend {
    cd d:\yoga_app_code\backend
    .\venv\Scripts\activate
    uvicorn main:app --reload --host 0.0.0.0 --port 8000
}

function Start-YogaApp {
    cd d:\yoga_app_code\flutter_app
    flutter run
}
```

**macOS/Linux (.bashrc or .zshrc):**
```bash
alias yoga-backend="cd ~/yoga_app_code/backend && source venv/bin/activate && uvicorn main:app --reload --host 0.0.0.0 --port 8000"
alias yoga-app="cd ~/yoga_app_code/flutter_app && flutter run"
alias yoga-ip="ifconfig | grep 'inet ' | grep -v 127.0.0.1"
```

---

## 📚 Additional Resources

- [Flutter Commands](https://docs.flutter.dev/reference/flutter-cli)
- [FastAPI Deployment](https://fastapi.tiangolo.com/deployment/)
- [Uvicorn Documentation](https://www.uvicorn.org/)
- [ADB Commands](https://developer.android.com/studio/command-line/adb)

---

**Quick Reference Card:**
```
Backend: uvicorn main:app --reload --host 0.0.0.0 --port 8000
Flutter: flutter run
IP: ipconfig (Windows) | ifconfig (macOS/Linux)
Devices: flutter devices
Clean: flutter clean
Doctor: flutter doctor
```
