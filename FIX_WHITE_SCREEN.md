# 🔧 Fix White Screen Issue

## Problem
You're seeing a white/blank screen when opening http://localhost:3000

## Quick Fix (Recommended)

### Option 1: Use Fix Script
```powershell
.\fix-frontend.ps1
```

This will:
1. Stop conflicting processes
2. Clean Next.js cache
3. Restart frontend server

### Option 2: Manual Fix
```powershell
# 1. Stop all node processes on port 3000
Get-NetTCPConnection -LocalPort 3000 | Select-Object -ExpandProperty OwningProcess -Unique | ForEach-Object { Stop-Process -Id $_ -Force }

# 2. Clean Next.js cache
cd frontend
Remove-Item -Path .next -Recurse -Force
Remove-Item -Path node_modules\.cache -Recurse -Force -ErrorAction SilentlyContinue

# 3. Restart frontend
npm run dev
```

## Common Causes

### 1. Multiple Processes Running
**Symptom:** Port 3000 is already in use  
**Fix:** Kill all node processes and restart

```powershell
# Check what's using port 3000
Get-NetTCPConnection -LocalPort 3000

# Kill the processes
Get-NetTCPConnection -LocalPort 3000 | Select-Object -ExpandProperty OwningProcess -Unique | ForEach-Object { Stop-Process -Id $_ -Force }
```

### 2. Corrupted Build Cache
**Symptom:** White screen, no errors in console  
**Fix:** Delete .next folder and rebuild

```powershell
cd frontend
Remove-Item -Path .next -Recurse -Force
npm run dev
```

### 3. Missing Dependencies
**Symptom:** Module not found errors  
**Fix:** Reinstall dependencies

```powershell
cd frontend
Remove-Item -Path node_modules -Recurse -Force
npm install
npm run dev
```

### 4. JavaScript Errors
**Symptom:** Errors in browser console  
**Fix:** Check browser console (F12) for specific errors

## Testing Steps

### Step 1: Test Connection
Open `frontend-test.html` in your browser to check:
- ✅ Frontend server is running
- ✅ API server is accessible
- ✅ Page loads correctly

### Step 2: Check Browser Console
1. Open http://localhost:3000
2. Press F12 to open Developer Tools
3. Go to Console tab
4. Look for any red error messages

### Step 3: Check Terminal Output
Look for these messages in your terminal:
- ✅ `Ready in X ms` - Server started successfully
- ✅ `compiled successfully` - Build completed
- ❌ `Error:` - Something went wrong

## Detailed Troubleshooting

### Check 1: Is Frontend Running?
```powershell
# Check if port 3000 is listening
Get-NetTCPConnection -LocalPort 3000 -State Listen
```

**Expected:** Should show LISTENING state  
**If not:** Start frontend with `cd frontend && npm run dev`

### Check 2: Is There a Build Error?
```powershell
cd frontend
npm run build
```

**Expected:** Build completes without errors  
**If errors:** Fix the errors shown, then run `npm run dev`

### Check 3: Are Dependencies Installed?
```powershell
Test-Path frontend\node_modules
```

**Expected:** Should return True  
**If False:** Run `cd frontend && npm install`

### Check 4: Is Next.js Cache Corrupted?
```powershell
cd frontend
Remove-Item -Path .next -Recurse -Force
npm run dev
```

**Expected:** Fresh build should work  
**If not:** Check for JavaScript errors

## Browser-Specific Issues

### Chrome/Edge
1. Clear cache: Ctrl+Shift+Delete
2. Hard reload: Ctrl+Shift+R
3. Disable extensions
4. Try incognito mode

### Firefox
1. Clear cache: Ctrl+Shift+Delete
2. Hard reload: Ctrl+F5
3. Disable extensions
4. Try private window

## Still Not Working?

### Try the Demo File
If frontend still doesn't work, use the demo file:
```
Double-click: demo.html
```

This shows the complete UI without needing the backend.

### Check Logs
Look at the terminal where you ran `npm run dev`:
- Look for compilation errors
- Look for module not found errors
- Look for port conflict errors

### Nuclear Option (Last Resort)
```powershell
# Stop everything
Get-Process node | Stop-Process -Force

# Clean everything
cd frontend
Remove-Item -Path .next -Recurse -Force
Remove-Item -Path node_modules -Recurse -Force

# Reinstall and restart
npm install
npm run dev
```

## Expected Output

When frontend starts correctly, you should see:
```
> frontend@0.1.0 dev
> next dev

  ▲ Next.js 14.x.x
  - Local:        http://localhost:3000
  - Network:      http://192.168.x.x:3000

 ✓ Ready in 2.5s
```

## What Should You See?

### Homepage (http://localhost:3000)
- Title: "Predictive Maintenance System"
- Description text
- Three feature cards
- API status indicator

### Dashboard (http://localhost:3000/dashboard)
- Header with search, dark mode, notifications
- Navigation tabs
- Stats cards
- Quick actions

## Common Error Messages

### "Port 3000 is already in use"
**Fix:** Kill the process using port 3000
```powershell
Get-NetTCPConnection -LocalPort 3000 | Select-Object -ExpandProperty OwningProcess -Unique | ForEach-Object { Stop-Process -Id $_ -Force }
```

### "Module not found"
**Fix:** Install dependencies
```powershell
cd frontend
npm install
```

### "Failed to compile"
**Fix:** Check the error message and fix the code issue

### "ECONNREFUSED"
**Fix:** Backend is not running. Start it:
```powershell
cd services/api
npm run dev
```

## Prevention

To avoid white screen issues in the future:

1. **Always stop servers properly**
   - Use Ctrl+C to stop, not just closing terminal
   
2. **Clean cache regularly**
   ```powershell
   cd frontend
   Remove-Item -Path .next -Recurse -Force
   ```

3. **Keep dependencies updated**
   ```powershell
   cd frontend
   npm update
   ```

4. **Use one terminal per service**
   - Terminal 1: Frontend
   - Terminal 2: API
   - Terminal 3: ML Service
   - Terminal 4: WebSocket

## Quick Reference

| Issue | Command |
|-------|---------|
| Kill port 3000 | `Get-NetTCPConnection -LocalPort 3000 \| Select-Object -ExpandProperty OwningProcess -Unique \| ForEach-Object { Stop-Process -Id $_ -Force }` |
| Clean cache | `cd frontend; Remove-Item -Path .next -Recurse -Force` |
| Reinstall deps | `cd frontend; npm install` |
| Start frontend | `cd frontend; npm run dev` |
| Test connection | Open `frontend-test.html` |
| View demo | Open `demo.html` |

## Need More Help?

1. **Check frontend-test.html** - Diagnoses connection issues
2. **Check backend-test.html** - Tests backend services
3. **Check demo.html** - Shows what it should look like
4. **Check browser console (F12)** - Shows JavaScript errors
5. **Check terminal output** - Shows build errors

## Success Checklist

- [ ] Port 3000 is free
- [ ] Frontend server started
- [ ] "Ready" message shown
- [ ] No errors in terminal
- [ ] No errors in browser console
- [ ] Page loads with content
- [ ] Can navigate to dashboard

## Contact

If you're still stuck:
1. Check the terminal output for errors
2. Check browser console (F12) for errors
3. Try the demo.html file
4. Try the frontend-test.html file

---

**Quick Fix:** Run `.\fix-frontend.ps1` and wait for "Ready" message!
