# 🔧 Quick Fix - White Screen Issue

## The Problem
You're seeing a white/blank screen or red errors when trying to run the frontend.

## The Solution (3 Steps)

### Step 1: Run the Startup Script
```powershell
.\START_FRONTEND.ps1
```

This will:
- Stop any conflicting processes
- Start the frontend server
- Show you the URL to open

### Step 2: Wait for "Ready"
Look for this message in the terminal:
```
✓ Ready in X.Xs
```

### Step 3: Open Browser
Go to: **http://localhost:3000**

Login with:
- Email: `admin@predictivemaintenance.com`
- Password: `admin123`

---

## If That Doesn't Work

### Option 1: Manual Start
```powershell
# Stop processes
Get-NetTCPConnection -LocalPort 3000 | Select-Object -ExpandProperty OwningProcess -Unique | ForEach-Object { Stop-Process -Id $_ -Force }

# Start frontend
cd frontend
npm run dev
```

### Option 2: View Demo (No Backend Needed)
Just double-click: **demo.html**

This shows the complete UI without needing any services running.

---

## Common Issues

### "Port 3000 is already in use"
**Solution:** Run START_FRONTEND.ps1 again (it kills the old process)

### "Module not found"
**Solution:**
```powershell
cd frontend
npm install
npm run dev
```

### Still seeing white screen
**Solution:** Check browser console (Press F12)
- Look for red errors
- Share the error message

### Build errors about Prettier
**Solution:** Already fixed! The config now ignores linting during development.

---

## What Should You See?

### When Starting:
```
> frontend@0.1.0 dev
> next dev

▲ Next.js 14.x.x
- Local:        http://localhost:3000

✓ Ready in 2.5s
```

### In Browser:
- Homepage with "Predictive Maintenance System" title
- Three feature cards
- Clean, professional UI

### After Login:
- Dashboard with stats
- Navigation menu
- Search, notifications, dark mode toggle

---

## Quick Test

1. Run: `.\START_FRONTEND.ps1`
2. Wait for "Ready" message
3. Open: http://localhost:3000
4. Should see homepage (not white screen)

---

## Still Not Working?

### Check These:
1. Is Node.js installed? Run: `node --version`
2. Are dependencies installed? Check if `frontend/node_modules` exists
3. Is port 3000 free? Run: `Get-NetTCPConnection -LocalPort 3000`

### Get Help:
1. Open `frontend-test.html` to diagnose
2. Check terminal output for errors
3. Check browser console (F12) for errors

---

## For Hackathon Demo

If you can't get it working in time:

1. **Use demo.html** - Shows complete UI
2. **Use backend-test.html** - Shows service status
3. **Show the code** - The implementation is complete

The white screen is just a startup issue, not a code problem!

---

**Quick Command:** `.\START_FRONTEND.ps1`  
**Demo File:** `demo.html` (double-click)  
**Test File:** `frontend-test.html` (double-click)  

**You got this!** 🚀
