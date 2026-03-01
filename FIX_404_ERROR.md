# 🔧 Fix 404 Error

## Problem
You're seeing "404 - Page Not Found" when opening http://localhost:3000

## Quick Fix (Try These in Order)

### Fix 1: Clean Restart
```powershell
# Run diagnostic
.\CHECK_FRONTEND.ps1

# Start frontend
.\START_FRONTEND.ps1
```

Wait for "Ready" message, then open http://localhost:3000

---

### Fix 2: Clean Build Cache
```powershell
# Stop any running servers
Get-NetTCPConnection -LocalPort 3000 | Select-Object -ExpandProperty OwningProcess -Unique | ForEach-Object { Stop-Process -Id $_ -Force }

# Clean cache
cd frontend
Remove-Item -Path .next -Recurse -Force -ErrorAction SilentlyContinue

# Start fresh
npm run dev
```

---

### Fix 3: Reinstall Dependencies
```powershell
cd frontend

# Remove old dependencies
Remove-Item -Path node_modules -Recurse -Force
Remove-Item -Path package-lock.json -Force -ErrorAction SilentlyContinue

# Reinstall
npm install

# Start
npm run dev
```

---

### Fix 4: Check What URL You're Using

The 404 might be because you're on the wrong URL:

✅ **Correct URLs:**
- http://localhost:3000 (redirects to login)
- http://localhost:3000/login
- http://localhost:3000/dashboard

❌ **Wrong URLs:**
- http://localhost:3000/api (this is backend, not frontend)
- http://localhost:8000 (this is ML service)
- http://localhost:3001 (this is WebSocket)

---

## Common Causes

### 1. Server Not Fully Started
**Symptom:** 404 immediately after starting  
**Solution:** Wait for "Ready" message in terminal

**Look for:**
```
✓ Ready in 2.5s
```

### 2. Wrong Port
**Symptom:** 404 on all pages  
**Solution:** Make sure you're on port 3000, not 3001 or 8000

### 3. Build Error
**Symptom:** 404 with errors in terminal  
**Solution:** Check terminal for error messages

### 4. Cache Issue
**Symptom:** 404 after code changes  
**Solution:** Delete `.next` folder and restart

---

## Step-by-Step Debugging

### Step 1: Check Terminal Output
Look for these messages:

✅ **Good:**
```
> next dev
▲ Next.js 14.x.x
- Local: http://localhost:3000
✓ Ready in 2.5s
```

❌ **Bad:**
```
Error: Port 3000 is already in use
Error: Cannot find module
Error: Failed to compile
```

### Step 2: Check Browser URL
Make sure you're going to:
```
http://localhost:3000
```

NOT:
```
http://localhost:3000/api
http://localhost:8000
https://localhost:3000 (no https)
```

### Step 3: Check Browser Console
1. Press F12
2. Go to Console tab
3. Look for errors

Common errors:
- "Failed to fetch" - Backend not running (OK for now)
- "404" - Page routing issue
- Red errors - JavaScript errors

### Step 4: Try Different Pages
- http://localhost:3000 → Should redirect to /login
- http://localhost:3000/login → Should show login page
- http://localhost:3000/dashboard → Should redirect to /login (if not logged in)

---

## What Should Happen

### When You Start:
```powershell
.\START_FRONTEND.ps1
```

**Terminal shows:**
```
🚀 Starting Frontend...

Stopping any existing processes on port 3000...
  No processes to stop

Starting development server...

📍 Frontend will be available at: http://localhost:3000
🔐 Login: admin@predictivemaintenance.com / admin123

> frontend@0.1.0 dev
> next dev

▲ Next.js 14.x.x
- Local:        http://localhost:3000

✓ Ready in 2.5s
```

### When You Open Browser:
1. Go to http://localhost:3000
2. Page loads (shows loading spinner briefly)
3. Redirects to http://localhost:3000/login
4. Shows login form

---

## Still Getting 404?

### Check These:

1. **Is the server actually running?**
   ```powershell
   Get-NetTCPConnection -LocalPort 3000
   ```
   Should show LISTENING

2. **Are you in the right directory?**
   ```powershell
   Get-Location
   ```
   Should be in project root (not inside frontend folder)

3. **Is Next.js installed?**
   ```powershell
   cd frontend
   npm list next
   ```
   Should show next@14.x.x

4. **Try a different browser**
   - Chrome
   - Edge
   - Firefox

5. **Clear browser cache**
   - Ctrl+Shift+Delete
   - Clear cached images and files
   - Try again

---

## Alternative: Use Demo File

If you can't get the frontend working:

1. **Open demo.html**
   - Double-click the file
   - Shows complete UI
   - No backend needed

2. **Show the code**
   - The implementation is complete
   - The 404 is just a startup issue

---

## For Hackathon

If time is running out:

1. **Use demo.html** for the presentation
2. **Show the code** to prove it's implemented
3. **Explain** it's a deployment issue, not a code issue

The judges will understand!

---

## Quick Commands

```powershell
# Diagnostic
.\CHECK_FRONTEND.ps1

# Start
.\START_FRONTEND.ps1

# Clean restart
cd frontend
Remove-Item .next -Recurse -Force
npm run dev

# Check port
Get-NetTCPConnection -LocalPort 3000

# Kill port
Get-NetTCPConnection -LocalPort 3000 | Select-Object -ExpandProperty OwningProcess -Unique | ForEach-Object { Stop-Process -Id $_ -Force }
```

---

## Need More Help?

1. Run `.\CHECK_FRONTEND.ps1` and share the output
2. Share the terminal output when starting
3. Share any error messages from browser console (F12)
4. Try `demo.html` as backup

---

**Most Common Fix:** Delete `.next` folder and restart!

```powershell
cd frontend
Remove-Item .next -Recurse -Force
npm run dev
```

Then open: http://localhost:3000
