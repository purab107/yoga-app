# Requirements - Yoga App

This document lists all the software and tools required to run the Yoga App (Flutter mobile app with backend API).

## 📋 System Requirements

### Operating System
- **Windows 10/11** (64-bit)
- **macOS** (10.14 or later)
- **Linux** (64-bit)

### Hardware
- **RAM**: Minimum 8GB (16GB recommended)
- **Storage**: At least 10GB free space
- **Processor**: Intel i5 or equivalent (for running emulators)

---

## 🐍 Backend Requirements

### 1. Python
- **Version**: Python 3.9, 3.10, or 3.11
- **Download**: [python.org/downloads](https://www.python.org/downloads/)
- **Verify Installation**:
  ```bash
  python --version
  ```

### 2. pip (Python Package Manager)
- Usually comes with Python installation
- **Verify Installation**:
  ```bash
  pip --version
  ```

### 3. Python Packages (Auto-installed from requirements.txt)
The following packages will be installed automatically:
- `fastapi==0.109.0` - Web framework
- `uvicorn[standard]==0.27.0` - ASGI server
- `python-multipart==0.0.6` - File upload handling
- `opencv-python==4.9.0.80` - Video processing
- `tensorflow==2.15.0` - Machine learning model
- `numpy==1.26.3` - Numerical computing
- `gunicorn==21.2.0` - Production server

---

## 📱 Flutter App Requirements

### 1. Flutter SDK
- **Version**: Flutter 3.0.0 or later (SDK constraint: >=3.0.0 <4.0.0)
- **Download**: [flutter.dev/docs/get-started/install](https://flutter.dev/docs/get-started/install)
- **Verify Installation**:
  ```bash
  flutter --version
  flutter doctor
  ```

### 2. Dart SDK
- Comes bundled with Flutter SDK
- **Verify Installation**:
  ```bash
  dart --version
  ```

### 3. Flutter Packages (Auto-installed from pubspec.yaml)
The following packages will be installed automatically:
- `cupertino_icons: ^1.0.2` - iOS style icons
- `file_picker: ^8.0.0` - File selection
- `http: ^1.2.0` - HTTP requests to backend
- `video_player: ^2.8.0` - Video playback

---

## 📱 Mobile Development Requirements

### For Android Development
1. **Android Studio**
   - Download: [developer.android.com/studio](https://developer.android.com/studio)
   - Required components:
     - Android SDK
     - Android SDK Platform-Tools
     - Android Emulator

2. **Java Development Kit (JDK)**
   - JDK 11 or later
   - Usually installed with Android Studio

3. **Android Device** (Choose one):
   - Physical Android device with USB debugging enabled
   - Android Emulator (via Android Studio)

### For iOS Development (macOS only)
1. **Xcode**
   - Download from Mac App Store
   - Version 12.0 or later

2. **CocoaPods**
   - Install via Terminal:
     ```bash
     sudo gem install cocoapods
     ```

3. **iOS Device** (Choose one):
   - Physical iOS device
   - iOS Simulator (via Xcode)

---

## 🌐 Network Requirements

### For Backend Server
- **Port 8000** must be available (default backend port)
- If using physical device, PC and device must be on the same network

### For Flutter App
- Internet connection (for first-time package downloads)
- Access to backend server (same network if using local IP)

---

## 🛠️ Development Tools (Optional but Recommended)

### Code Editors
- **Visual Studio Code** (Recommended)
  - Flutter extension
  - Python extension
- **Android Studio** (Alternative for Flutter)
- **IntelliJ IDEA** (Alternative for Flutter)

### Version Control
- **Git** (for cloning/managing code)
  - Download: [git-scm.com](https://git-scm.com/)

---

## ✅ Verification Checklist

Before running the app, verify all requirements:

### Backend:
- [ ] Python 3.9+ installed
- [ ] pip available
- [ ] Can create Python virtual environment

### Flutter:
- [ ] Flutter SDK installed
- [ ] `flutter doctor` shows no critical errors
- [ ] At least one device available (emulator or physical)

### Network:
- [ ] Port 8000 is available
- [ ] PC and mobile device on same network (if using physical device)

### Commands Work:
```bash
# Test these commands:
python --version
pip --version
flutter --version
flutter doctor
```

---

## 📚 Additional Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [FastAPI Documentation](https://fastapi.tiangolo.com/)
- [TensorFlow Documentation](https://www.tensorflow.org/)
- [Python Virtual Environments](https://docs.python.org/3/tutorial/venv.html)

---

## 🆘 Troubleshooting

### "python not found"
- Ensure Python is added to system PATH during installation
- Try `python3` instead of `python`

### "flutter not found"
- Add Flutter bin directory to system PATH
- Restart terminal/command prompt

### Flutter Doctor Issues
- Run `flutter doctor` and follow the instructions for each issue
- Most issues can be resolved by installing missing components

### Port 8000 Already in Use
- Change backend port in `backend/main.py`
- Update Flutter API config accordingly
