# 🚀 How to Start the Frontend

## The Easiest Way (Windows)

### Option 1: Double-click this file
```
start.bat
```

### Option 2: Run in PowerShell
```powershell
.\START.ps1
```

### Option 3: Manual
```powershell
cd frontend
npm run dev
```

---

## What to Do After Running

### 1. Wait for This Message:
```
✓ Ready in 2.5s
```

### 2. Open Your Browser:
```
http://localhost:3000
```

### 3. Login:
- Email: `admin@predictivemaintenance.com`
- Password: `admin123`

---

## If You Get Errors

### "Port 3000 is already in use"
Run this first:
```powershell
Get-NetTCPConnection -LocalPort 3000 | Select-Object -ExpandProperty OwningProcess -Unique | ForEach-Object { Stop-Process -Id $_ -Force }
```

Then try again.

### "Module not found"
```powershell
cd frontend
npm install
npm run dev
```

### "404 Page Not Found"
1. Make sure you see "Ready" message
2. Go to: `http://localhost:3000/login` directly
3. Clear browser cache (Ctrl+Shift+Delete)

---

## Still Not Working?

### Use the Demo File
Just double-click: **demo.html**

This shows the complete UI without any setup!

---

## Quick Commands

```powershell
# Start (easiest)
.\start.bat

# Or
.\START.ps1

# Or manual
cd frontend
npm run dev

# Kill port 3000
Get-Process node | Stop-Process -Force

# Clean cache
Remove-Item frontend\.next -Recurse -Force

# Reinstall
cd frontend
Remove-Item node_modules -Recurse -Force
npm install
```

---

## What You Should See

### In Terminal:
```
> next dev
▲ Next.js 14.x.x
- Local: http://localhost:3000
✓ Ready in 2.5s
```

### In Browser:
- Login page with email/password fields
- Clean, professional design
- No 404 errors

---

## Files You Can Use

| File | What It Does |
|------|-------------|
| `start.bat` | Easiest - just double-click |
| `START.ps1` | PowerShell version |
| `demo.html` | Shows UI without backend |
| `frontend-test.html` | Tests connection |

---

**TL;DR:** 

1. Double-click `start.bat`
2. Wait for "Ready"
3. Open http://localhost:3000

Done! 🎉
