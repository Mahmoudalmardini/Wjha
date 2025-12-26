# URGENT FIX INSTRUCTIONS 🚨

## The Problem
The app is STILL using the old IP `192.168.1.101` because:
- Hot restart (R) does NOT reload the dependency injection container
- The Dio HTTP client is cached with the old IP address
- You need a COMPLETE app restart, not just hot restart

## ✅ FIX - Do These Steps RIGHT NOW:

### Step 1: Stop Flutter
In Terminal 4 (where Flutter is running):
```
Press: q (lowercase q)
```
Wait for it to say "Application finished"

### Step 2: Start Flutter Again
In Terminal 4, type:
```
flutter run
```
Press Enter and wait for the app to install and start on your phone

### Step 3: Test
- Open the registration page
- Enter name and email
- Click "Create Account"
- Watch the terminal output

## What You Should See in Terminal:
After the fix, you should see this in the terminal logs:
```
🔗 API URL: http://10.97.246.205:8000
DIO LOG: uri: http://10.97.246.205:8000/auth/send-verification-code
```

NOT this (old/wrong IP):
```
DIO LOG: uri: http://192.168.1.101:8000/auth/send-verification-code
```

## If It STILL Doesn't Work After Complete Restart:

### Option A: Check Phone WiFi Connection
1. Open Settings on your phone
2. Go to WiFi settings
3. Make sure you're connected to the SAME WiFi as your computer
4. Not on mobile data or guest network

### Option B: Test Backend from Phone Browser
1. Open browser on your phone
2. Type: http://10.97.246.205:8000/auth/roles
3. You should see JSON data or an error (not "can't connect")

### Option C: Add Firewall Rule
1. Right-click: add_firewall_rule.bat
2. Select "Run as administrator"
3. Click "Yes"
4. Restart the Flutter app

### Option D: Try Alternative IP Addresses
If 10.97.246.205 doesn't work, edit environment.dart and try:

Your computer has these IPs:
- 10.97.246.205 (most likely your WiFi)
- 10.2.0.2
- 172.22.144.1

To change:
1. Open: lib/core/config/environment.dart
2. Change line 13 to use a different IP
3. Save
4. Stop Flutter (press q)
5. Start Flutter again (flutter run)

### Option E: Check Your Computer's Current IP
Your computer IP might have changed. Run:
```powershell
ipconfig
```
Look for "IPv4 Address" under "Wireless LAN adapter Wi-Fi"

## Checklist Before Testing:
- [ ] Stopped Flutter completely (pressed 'q')
- [ ] Started Flutter again (flutter run)
- [ ] Phone and computer on same WiFi
- [ ] No VPN running
- [ ] Backend Docker containers running (docker ps)
- [ ] Firewall rule added (if needed)

## Success Indicators:
✅ Terminal shows new IP: 10.97.246.205:8000
✅ Connection succeeds (or gives different error)
✅ App moves to verification code page
✅ No 50-second timeout

## Still Stuck?
Read: TROUBLESHOOTING_NETWORK.md for complete guide

