# Network Troubleshooting Guide for Wejha Flutter App

## 🔴 Problem
The Flutter app keeps loading when creating a new account and never moves to the next page.

## ✅ Root Cause
The app was trying to connect to **`192.168.1.101:8000`** but your backend server is actually running on **`10.97.246.205:8000`**.

## 🎯 Solution Applied
Updated `lib/core/config/environment.dart` to use the correct IP: **`10.97.246.205:8000`**

---

## 📋 Steps to Fix

### Step 1: Hot Restart Your Flutter App ⚡
1. Go to the terminal where Flutter is running (Terminal 4)
2. Press **`R`** (capital R) to perform a hot restart
3. Wait for the app to restart on your phone
4. Try creating an account again

### Step 2: Verify Network Connection 🌐
Make sure:
- ✅ Your phone is connected to WiFi
- ✅ Your computer is connected to the **same WiFi network**
- ✅ Both devices are not on a guest network (which often isolates devices)

### Step 3: Test the Connection from Your Phone 📱
You can test if your phone can reach the backend by:
1. Open a browser on your phone
2. Go to: `http://10.97.246.205:8000/auth/roles`
3. You should see JSON data or an error message (not a "can't connect" error)

---

## 🔧 Alternative Solutions (If the Above Doesn't Work)

### Option A: Check Your Computer's IP Address
Your IP address might have changed. To get your current IP:

**On Windows:**
```powershell
ipconfig
```
Look for "IPv4 Address" under your WiFi adapter (usually "Wireless LAN adapter Wi-Fi")

**On Mac/Linux:**
```bash
ifconfig
# or
ip addr show
```

Then update `lib/core/config/environment.dart` with the new IP.

### Option B: Use a Different IP Address
If `10.97.246.205` doesn't work, try these alternatives from your computer:
- `10.2.0.2`
- `172.22.144.1`

Update the environment file and hot restart the app.

### Option C: Disable Windows Firewall Temporarily
⚠️ **Only for testing purposes:**

1. Open Windows Defender Firewall
2. Click "Turn Windows Defender Firewall on or off"
3. Turn off for "Private networks" (the one your WiFi is on)
4. Test the app
5. **Remember to turn it back on afterwards!**

### Option D: Add Firewall Rule (Recommended)
Instead of disabling the firewall, create a rule:

1. Open Windows Defender Firewall with Advanced Security
2. Click "Inbound Rules" → "New Rule"
3. Select "Port" → Next
4. Select "TCP" → Specific local ports: `8000` → Next
5. Select "Allow the connection" → Next
6. Check all profiles → Next
7. Name it "Laravel Docker Backend" → Finish

---

## 🐛 Backend Issues

### If Backend is Not Responding:
Check Docker containers are running:
```powershell
docker ps
```

You should see:
- `wajha_app` (Backend)
- `wajha_mysql` (Database)
- `wajha_redis` (Cache)

### Restart Backend:
```powershell
cd backend
docker-compose down
docker-compose up
```

### View Backend Logs:
```powershell
docker logs wajha_app --tail 50
```

---

## 🎨 How to Change the IP Address in Future

### File: `lib/core/config/environment.dart`

```dart
static final Map<Environment, String> _baseUrls = {
  // Replace 10.97.246.205 with your computer's current WiFi IP
  Environment.development: 'http://YOUR_COMPUTER_IP:8000',
  Environment.production: 'https://web-production-0d7b4.up.railway.app',
};
```

After changing:
1. Save the file
2. Press `R` in Flutter terminal to hot restart
3. Test the app

---

## 📊 Current Configuration

- **Backend URL:** `http://10.97.246.205:8000`
- **Backend Status:** ✅ Running (Docker)
- **Port 8000:** ✅ Listening on all interfaces
- **API Endpoint:** `/auth/send-verification-code`
- **Connect Timeout:** 50 seconds
- **Retry Attempts:** 3 times

---

## ❓ Common Questions

### Q: Why does the app take so long to fail?
A: The app tries to connect with a 50-second timeout and retries 3 times (50s × 3 = 2.5 minutes).

### Q: Can I use localhost?
A: No. `localhost` or `127.0.0.1` refers to the phone itself, not your computer.

### Q: What about 10.0.2.2?
A: That's only for **Android Emulator** running on the same computer. It won't work on a physical device.

### Q: My IP keeps changing. What can I do?
A: 
1. Set a static IP in your router for your computer
2. Or use your computer's hostname instead (might not work on all networks)
3. Or deploy backend to production and use that URL

---

## 📞 Need More Help?

If none of these solutions work, check:
1. **Phone Settings:** Some phones have "Mobile Data Override" that ignores WiFi
2. **VPN:** Disable any VPN on phone or computer
3. **Network Isolation:** Some routers have "AP Isolation" enabled
4. **Proxy:** Make sure no proxy is configured on your phone

---

## ✅ Success Checklist

- [ ] Updated environment.dart with correct IP
- [ ] Hot restarted Flutter app (Press `R`)
- [ ] Phone and computer on same WiFi
- [ ] Tested connection from phone browser
- [ ] Backend Docker containers are running
- [ ] Port 8000 is not blocked by firewall
- [ ] No VPN is interfering
- [ ] App successfully creates account! 🎉

