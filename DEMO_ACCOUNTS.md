# 🔐 Demo Accounts

## Available Demo Accounts

Your login page now supports **4 different user roles**!

---

## 1. Admin Account 👑

**Email:** `admin@predictivemaintenance.com`  
**Password:** `admin123`  
**Role:** Administrator  
**Access:** Full system access

**Permissions:**
- ✅ View all data
- ✅ Create/Edit/Delete equipment
- ✅ Manage users
- ✅ Configure system settings
- ✅ View all reports
- ✅ Manage alerts and tasks

---

## 2. Manager Account 📊

**Email:** `manager@predictivemaintenance.com`  
**Password:** `manager123`  
**Role:** Manager  
**Access:** Management access

**Permissions:**
- ✅ View all data
- ✅ Create/Edit equipment
- ✅ Assign tasks
- ✅ View reports
- ✅ Acknowledge alerts
- ❌ Cannot delete equipment
- ❌ Cannot manage users

---

## 3. Technician Account 🔧

**Email:** `tech@predictivemaintenance.com`  
**Password:** `tech123`  
**Role:** Technician  
**Access:** Maintenance access

**Permissions:**
- ✅ View equipment
- ✅ Update task status
- ✅ View alerts
- ✅ Add maintenance notes
- ❌ Cannot create equipment
- ❌ Cannot delete data
- ❌ Cannot view reports

---

## 4. Viewer Account 👁️

**Email:** `viewer@predictivemaintenance.com`  
**Password:** `viewer123`  
**Role:** Viewer  
**Access:** Read-only access

**Permissions:**
- ✅ View equipment
- ✅ View alerts
- ✅ View predictions
- ✅ View dashboard
- ❌ Cannot edit anything
- ❌ Cannot create data
- ❌ Cannot delete data

---

## How to Use

### Method 1: Click to Login (Easiest)
1. Go to http://localhost:3000/login
2. Click "Show Demo Accounts"
3. Click any account card
4. Automatically logs you in!

### Method 2: Manual Entry
1. Go to http://localhost:3000/login
2. Enter email and password
3. Click "Sign in"

### Method 3: Type Credentials
Just type the email and password from the list above.

---

## Password Pattern

All passwords follow the same pattern:
```
[role]123
```

Examples:
- Admin: `admin123`
- Manager: `manager123`
- Technician: `tech123`
- Viewer: `viewer123`

Easy to remember!

---

## Visual Guide

When you click "Show Demo Accounts", you'll see:

```
┌─────────────────────────────────────┐
│ 👑 Admin                            │
│ admin@predictivemaintenance.com     │
│                        Full Access  │
└─────────────────────────────────────┘

┌─────────────────────────────────────┐
│ 📊 Manager                          │
│ manager@predictivemaintenance.com   │
│                            Manage   │
└─────────────────────────────────────┘

┌─────────────────────────────────────┐
│ 🔧 Technician                       │
│ tech@predictivemaintenance.com      │
│                          Maintain   │
└─────────────────────────────────────┘

┌─────────────────────────────────────┐
│ 👁️ Viewer                           │
│ viewer@predictivemaintenance.com    │
│                        View Only    │
└─────────────────────────────────────┘
```

---

## For Hackathon Demo

### Show Different Roles
1. **Start with Admin** - Show full capabilities
2. **Switch to Manager** - Show management view
3. **Switch to Technician** - Show field worker view
4. **Switch to Viewer** - Show read-only access

### How to Switch Users
1. Logout (click Logout button)
2. Go back to login page
3. Click different account
4. Show different permissions

---

## Role Comparison

| Feature | Admin | Manager | Technician | Viewer |
|---------|-------|---------|------------|--------|
| View Dashboard | ✅ | ✅ | ✅ | ✅ |
| View Equipment | ✅ | ✅ | ✅ | ✅ |
| Create Equipment | ✅ | ✅ | ❌ | ❌ |
| Delete Equipment | ✅ | ❌ | ❌ | ❌ |
| Manage Tasks | ✅ | ✅ | ✅ | ❌ |
| View Reports | ✅ | ✅ | ❌ | ❌ |
| Manage Users | ✅ | ❌ | ❌ | ❌ |
| System Settings | ✅ | ❌ | ❌ | ❌ |

---

## Testing Each Role

### Test Admin
```
1. Login as admin
2. Go to Equipment page
3. Try creating new equipment
4. Try deleting equipment
5. Check all features work
```

### Test Manager
```
1. Login as manager
2. Go to Equipment page
3. Try creating equipment (should work)
4. Try deleting equipment (should work in demo)
5. Check reports access
```

### Test Technician
```
1. Login as tech
2. Go to Tasks page
3. Try updating task status
4. Check equipment view
5. Verify limited access
```

### Test Viewer
```
1. Login as viewer
2. Try to edit anything
3. Should only see view options
4. No create/edit/delete buttons
```

---

## Quick Reference Card

```
┌──────────────────────────────────────────┐
│         DEMO ACCOUNTS CHEAT SHEET        │
├──────────────────────────────────────────┤
│ Admin:      admin@...com / admin123      │
│ Manager:    manager@...com / manager123  │
│ Technician: tech@...com / tech123        │
│ Viewer:     viewer@...com / viewer123    │
├──────────────────────────────────────────┤
│ Pattern: [role]@predictivemaintenance.com│
│ Password: [role]123                      │
└──────────────────────────────────────────┘
```

---

## For Presentation

### Script
> "Our system supports role-based access control with 4 user types. Let me show you..."
> 
> *Click Admin account*
> 
> "As an admin, I have full access to all features..."
> 
> *Show features*
> 
> *Logout and click Manager*
> 
> "As a manager, I can manage operations but not system settings..."
> 
> *Show differences*

---

## Troubleshooting

### Issue: Account doesn't work
**Solution:** Make sure you're using the exact email and password

### Issue: Can't see "Show Demo Accounts" button
**Solution:** Scroll down on the login page

### Issue: Wrong permissions
**Solution:** Check which account you're logged in as (shown in header)

---

## Summary

✅ **4 Demo Accounts**  
✅ **Different Roles**  
✅ **One-Click Login**  
✅ **Easy to Remember**  
✅ **Perfect for Demo**  

---

**Quick Start:**
1. Go to http://localhost:3000/login
2. Click "Show Demo Accounts"
3. Click any account
4. Explore!

🎉 **All accounts work without backend!**
