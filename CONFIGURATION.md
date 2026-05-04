# Configuration Guide - Yoga App

This guide explains all configuration changes needed before running the Yoga App, with special focus on the IP address configuration.

---

## 🎯 Critical Configuration: Backend IP Address

### Why This Matters
The Flutter mobile app needs to know where to find the backend server. By default, the configuration file contains a placeholder IP address that **MUST** be changed to your PC's actual IP address.

---

## 📍 Step-by-Step: Configure Backend IP Address

### 1. Find Your PC's IP Address

#### Windows:
```bash
ipconfig
```

**Look for:**
```
Wireless LAN adapter Wi-Fi:
   IPv4 Address. . . . . . . . . . . : 192.168.1.100
```
or
```
Ethernet adapter Ethernet:
   IPv4 Address. . . . . . . . . . . : 192.168.1.100
```

#### macOS:
```bash
ipconfig getifaddr en0
```
or
```bash
ifconfig | grep "inet " | grep -v 127.0.0.1
```

#### Linux:
```bash
hostname -I
```
or
```bash
ip addr show | grep "inet " | grep -v 127.0.0.1
```

📝 **Note down your IP address** (e.g., `192.168.1.100`, `10.210.61.25`, etc.)

### 2. Update Flutter API Configuration

**File Location:** `d:\yoga_app_code\flutter_app\lib\config\api_config.dart`

**Open the file** in any text editor (VS Code, Notepad++, or even Notepad)

**Current content:**
```dart
/// API Configuration for Yoga App
/// Update baseUrl to switch between local and production environments
class ApiConfig {
  // 💻 Local Development URL (Active) - Update this if your PC's IP changes
  static const String baseUrl = 'http://10.210.61.25:8000';
  
  // 🌐 Production URL (Azure) - Uncomment to use Azure backend
  // static const String baseUrl = 'https://yoga-app-rg-dchbg5dtg8aah2fw.centralindia-01.azurewebsites.net';
  
  // API Endpoints
  static const String analyzeEndpoint = '$baseUrl/analyze-pose';
  static const String healthEndpoint = '$baseUrl/';
}
```

**Change line 5** to your PC's IP address:
```dart
static const String baseUrl = 'http://YOUR_IP_ADDRESS:8000';
```

**Example:**
If your IP is `192.168.1.100`, change it to:
```dart
static const String baseUrl = 'http://192.168.1.100:8000';
```

**Save the file** and close.

### 3. Verify Configuration

After starting the backend server, test the connection:

**From your mobile device's browser:**
```
http://YOUR_IP_ADDRESS:8000
```

You should see:
```json
{"message": "Yoga Pose Correction API is running"}
```

✅ If you see this message, your configuration is correct!
❌ If not, double-check your IP address and firewall settings.

---

## 🌐 Configuration Scenarios

### Scenario 1: Using Android Emulator (Same PC)

If running Flutter app in Android Emulator on the same PC as backend:

**Option A - Use special Android emulator IP:**
```dart
static const String baseUrl = 'http://10.0.2.2:8000';
```
☝️ `10.0.2.2` is a special alias to your PC's localhost from Android emulator

**Option B - Use your PC's actual IP:**
```dart
static const String baseUrl = 'http://192.168.1.100:8000';
```

### Scenario 2: Using Physical Device

**Requirements:**
- PC and mobile device must be on the **same WiFi network**
- Use your PC's actual IP address (not localhost)

```dart
static const String baseUrl = 'http://192.168.1.100:8000';
```

### Scenario 3: Using iOS Simulator (macOS)

iOS Simulator shares the same network as your Mac:

**Option A - Use localhost:**
```dart
static const String baseUrl = 'http://localhost:8000';
```

**Option B - Use Mac's IP:**
```dart
static const String baseUrl = 'http://192.168.1.100:8000';
```

### Scenario 4: Production/Azure Deployment

If using Azure or other cloud backend:

**Uncomment line 8** and **comment line 5**:
```dart
// static const String baseUrl = 'http://10.210.61.25:8000';
static const String baseUrl = 'https://your-azure-url.azurewebsites.net';
```

---

## 🔧 Other Configuration Options

### Backend Configuration

**File:** `d:\yoga_app_code\backend\main.py`

#### Change Backend Port:
```python
# Find this line at the bottom (if running directly with python):
if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)  # Change 8000 to your port
```

Or when using uvicorn command:
```bash
uvicorn main:app --host 0.0.0.0 --port 8080  # Use port 8080 instead
```

**⚠️ Remember:** If you change the port, update Flutter's `api_config.dart` accordingly!

#### CORS Configuration:
Already configured in `main.py` to allow all origins (development):
```python
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # For production, specify your frontend URL
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)
```

#### Model Path:
By default, uses relative path:
```python
SAVED_MODEL_PATH = os.path.join(os.path.dirname(__file__), "..", "model_prep", "yoga_savedmodel")
```

### Flutter App Configuration

**File:** `d:\yoga_app_code\flutter_app\pubspec.yaml`

#### App Name:
```yaml
name: yoga_app
description: A yoga pose analysis application
```

#### Flutter SDK Version:
```yaml
environment:
  sdk: '>=3.0.0 <4.0.0'
```

---

## 🔥 Firewall Configuration

### Windows Firewall

If the mobile app can't connect to backend, allow Python through firewall:

**Option 1 - Via Command:**
```bash
netsh advfirewall firewall add rule name="Python Backend" dir=in action=allow program="C:\Users\YourUser\AppData\Local\Programs\Python\Python39\python.exe" enable=yes
```

**Option 2 - Via GUI:**
1. Open Windows Defender Firewall
2. Click "Allow an app or feature through Windows Defender Firewall"
3. Click "Allow another app"
4. Browse to Python executable
5. Check both "Private" and "Public" boxes
6. Click "Add"

**Option 3 - Allow Port:**
```bash
netsh advfirewall firewall add rule name="Backend Port 8000" dir=in action=allow protocol=TCP localport=8000
```

### macOS Firewall

1. System Preferences → Security & Privacy → Firewall
2. Click "Firewall Options"
3. Add Python to allowed applications

### Linux Firewall (ufw)

```bash
sudo ufw allow 8000/tcp
sudo ufw reload
```

---

## 📱 Network Configuration

### Same WiFi Network Required

**For Physical Devices:**
- PC must be on WiFi (not ethernet, unless device can access it)
- Mobile device must be on the same WiFi network
- Some public/corporate WiFi networks block device-to-device communication

**To Verify Same Network:**
- Both devices should have IP addresses in the same range
- Example: PC is `192.168.1.100`, phone should be `192.168.1.xxx`

### Corporate/University Networks

Some networks have AP isolation (prevents devices from communicating):
- Try using a mobile hotspot from your phone
- Connect PC to phone's hotspot
- Use phone's hotspot IP as backend URL

---

## 🔄 When to Update Configuration

### IP Address Changes When:
- You switch WiFi networks
- Your router reassigns IP addresses (DHCP)
- You move to a different location
- Your PC restarts (sometimes)

### How to Handle:
1. Check PC's current IP: `ipconfig` (Windows) or `ifconfig` (macOS/Linux)
2. Update `api_config.dart` with new IP
3. **Hot restart** Flutter app: Press `R` in terminal
   - OR completely rebuild: `flutter run`

---

## ✅ Configuration Checklist

Before running the app, verify:

- [ ] Found PC's IP address using `ipconfig`/`ifconfig`
- [ ] Updated `flutter_app/lib/config/api_config.dart` with correct IP
- [ ] IP address format: `http://X.X.X.X:8000` (includes http://, ends with :8000)
- [ ] PC and mobile device on same WiFi network
- [ ] Firewall allows Python/port 8000
- [ ] Backend server starts successfully
- [ ] Can access backend from mobile browser: `http://YOUR_IP:8000`

---

## 🆘 Configuration Troubleshooting

### Problem: App says "Cannot connect to backend"

**Solutions:**
1. Verify IP in `api_config.dart` matches `ipconfig` output
2. Test in mobile browser: `http://YOUR_IP:8000`
3. Check firewall settings
4. Ensure both devices on same network
5. Try using `http://10.0.2.2:8000` if using Android emulator

### Problem: IP keeps changing

**Solutions:**
1. Set static IP on your PC (router settings)
2. Use Android emulator with `10.0.2.2`
3. Deploy backend to cloud (Azure, AWS)

### Problem: Backend accessible on PC but not from phone

**Solutions:**
1. Check firewall on PC
2. Verify same WiFi network
3. Try: `netsh advfirewall firewall add rule name="Backend" dir=in action=allow protocol=TCP localport=8000`
4. Disable WiFi isolation on router (if accessible)

---

## 📚 Advanced Configuration

### Environment Variables

Create `.env` file in backend folder:
```
BACKEND_PORT=8000
MODEL_PATH=../model_prep/yoga_savedmodel
DEBUG=True
```

### Multiple Environments

Create different config files:
- `api_config_dev.dart` - Development settings
- `api_config_prod.dart` - Production settings

Import the appropriate one in your code.

---

## 🎓 Summary

**Most Important Configuration:**
```dart
// In: flutter_app/lib/config/api_config.dart
static const String baseUrl = 'http://YOUR_PC_IP:8000';
```

**Remember:**
- ✅ Use actual IP for physical devices
- ✅ Use `10.0.2.2` for Android emulator
- ✅ Use `localhost` for iOS simulator
- ✅ Update whenever IP changes
- ✅ Test in browser first
