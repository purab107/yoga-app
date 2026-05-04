# How to Run - Yoga App

This guide provides step-by-step instructions to run the Yoga App (Flutter mobile app with backend API).

---

## 📖 Overview

The Yoga App consists of two components that must run simultaneously:
1. **Backend Server** (Python/FastAPI) - Processes videos and analyzes poses
2. **Flutter Mobile App** - User interface for video upload and results

---

## 🚀 Quick Start (First Time Setup)

### Step 1: Setup Backend

1. **Navigate to the project directory:**
   ```bash
   cd d:\yoga_app_code
   ```

2. **Go to backend folder:**
   ```bash
   cd backend
   ```

3. **Create Python virtual environment:**
   ```bash
   python -m venv venv
   ```

4. **Activate virtual environment:**
   - **Windows:**
     ```bash
     venv\Scripts\activate
     ```
   - **macOS/Linux:**
     ```bash
     source venv/bin/activate
     ```

5. **Install Python dependencies:**
   ```bash
   pip install -r requirements.txt
   ```
   ⏱️ This may take 5-10 minutes (TensorFlow is large)

6. **Start the backend server:**
   ```bash
   uvicorn main:app --reload --host 0.0.0.0 --port 8000
   ```

   ✅ **Backend is ready when you see:**
   ```
   INFO:     Uvicorn running on http://0.0.0.0:8000
   INFO:     Application startup complete.
   ```

### Step 2: Get Your PC's IP Address

**You need your PC's local IP address so the mobile app can connect to the backend.**

#### Windows:
```bash
ipconfig
```
Look for "IPv4 Address" under your active network adapter (e.g., `192.168.1.100`)

#### macOS/Linux:
```bash
ifconfig
```
or
```bash
ip addr show
```
Look for the IP address (e.g., `192.168.1.100`)

📝 **Note down this IP address** - you'll need it in Step 3!

### Step 3: Configure Flutter App

1. **Open a NEW terminal** (keep backend running in the first terminal)

2. **Navigate to Flutter app:**
   ```bash
   cd d:\yoga_app_code\flutter_app
   ```

3. **Edit API configuration:**
   - Open `lib/config/api_config.dart` in any text editor
   - Update line 5 with YOUR PC's IP address:
   ```dart
   static const String baseUrl = 'http://YOUR_IP_ADDRESS:8000';
   ```
   Example:
   ```dart
   static const String baseUrl = 'http://192.168.1.100:8000';
   ```
   - Save the file

### Step 4: Run Flutter App

1. **Install Flutter dependencies:**
   ```bash
   flutter pub get
   ```

2. **Check available devices:**
   ```bash
   flutter devices
   ```
   You should see at least one device (emulator or connected phone)

3. **Start an emulator** (if not using physical device):
   - **Android**: Open Android Studio → AVD Manager → Start emulator
   - **iOS**: Run `open -a Simulator` (macOS only)

4. **Run the Flutter app:**
   ```bash
   flutter run
   ```
   - If multiple devices are available, select one from the list
   - Or specify device: `flutter run -d <device-id>`

5. **Wait for app to build and launch** (first build takes 2-5 minutes)

---

## 🎯 Subsequent Runs (After First Setup)

### Every Time You Want to Run the App:

#### Terminal 1 - Start Backend:
```bash
cd d:\yoga_app_code\backend
venv\Scripts\activate        # Windows
# source venv/bin/activate   # macOS/Linux
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

#### Terminal 2 - Run Flutter App:
```bash
cd d:\yoga_app_code\flutter_app
flutter run
```

---

## 🔄 Alternative: Using Batch Script (Windows Only)

### Start Backend:
```bash
cd d:\yoga_app_code
start_backend.bat
```

---

## 📱 Using Physical Device vs Emulator

### Physical Android Device:
1. Enable **Developer Options** on your phone
2. Enable **USB Debugging**
3. Connect phone via USB
4. Allow USB debugging when prompted on phone
5. Verify: `flutter devices` should show your device
6. **IMPORTANT**: Phone and PC must be on the **same WiFi network**

### Physical iOS Device (macOS only):
1. Connect iPhone/iPad via USB
2. Trust the computer on your device
3. Run `flutter devices` to verify
4. **IMPORTANT**: Device and Mac must be on the **same WiFi network**

### Emulator:
- **Pros**: Don't need to worry about network configuration
- **Cons**: Slower performance, can't test real device features
- **Note**: Use PC's localhost IP or `10.0.2.2` for Android emulator

---

## 📊 Testing the Connection

### Test Backend Health:
1. With backend running, open browser
2. Visit: `http://localhost:8000`
3. You should see: `{"message": "Yoga Pose Correction API is running"}`

### Test from Mobile Device:
1. Open browser on your phone
2. Visit: `http://YOUR_PC_IP:8000` (e.g., `http://192.168.1.100:8000`)
3. You should see the same JSON message
4. ❌ If it doesn't work, check firewall settings

---

## 🛑 Stopping the App

### Stop Backend:
- Press `Ctrl + C` in the terminal running uvicorn
- Type `deactivate` to exit virtual environment

### Stop Flutter App:
- Press `q` in the terminal running Flutter
- Or press `Ctrl + C`

### Close Emulator:
- Simply close the emulator window

---

## 🔥 Hot Reload (During Development)

While the Flutter app is running:
- **Hot Reload**: Press `r` in terminal (quick refresh)
- **Hot Restart**: Press `R` in terminal (full restart)
- **Quit**: Press `q` in terminal

---

## 📝 Complete Workflow Example

```bash
# Terminal 1: Start Backend
cd d:\yoga_app_code\backend
venv\Scripts\activate
uvicorn main:app --reload --host 0.0.0.0 --port 8000

# Terminal 2: Check IP (in another terminal)
ipconfig  # Note your IP address

# Terminal 2: Update config
# Edit flutter_app\lib\config\api_config.dart with your IP

# Terminal 2: Run Flutter
cd d:\yoga_app_code\flutter_app
flutter run

# The app should now launch and connect to backend!
```

---

## 🎓 What Happens When You Run?

1. **Backend starts** → Loads TensorFlow model → Listens on port 8000
2. **Flutter app builds** → Connects to backend → Shows splash screen
3. **User uploads video** → Sent to backend via HTTP
4. **Backend processes** → Analyzes poses → Returns results
5. **Flutter displays** → Shows corrections and feedback

---

## 🆘 Troubleshooting

### Backend won't start:
- Check Python is installed: `python --version`
- Check port 8000 is free: `netstat -ano | findstr :8000`
- Try different port: `uvicorn main:app --host 0.0.0.0 --port 8080`

### Flutter won't run:
- Run `flutter doctor` and fix any issues
- Try `flutter clean` then `flutter pub get`
- Restart your IDE/editor

### App can't connect to backend:
- Verify you updated the IP in `api_config.dart`
- Check both devices are on same WiFi
- Check firewall isn't blocking port 8000
- Test backend in browser: `http://YOUR_IP:8000`

### Build errors:
- Delete `build` folder and run again
- Run `flutter clean`
- Check `flutter doctor` for missing dependencies

---

## 📚 Next Steps

After successfully running the app:
1. ✅ Test video upload functionality
2. ✅ Verify pose analysis works
3. ✅ Check results display correctly
4. 📖 Read [CONFIGURATION.md](CONFIGURATION.md) for advanced settings
5. 🔧 Read [COMMANDS.md](COMMANDS.md) for all available commands
