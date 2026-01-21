# 🔄 Automatic Sync Guide

## ✨ **What's Changed?**

Your app now **automatically syncs** with WordPress without needing to clear cache manually!

---

## 🚀 **Automatic Features**

### 1️⃣ **Daily Auto-Refresh** (Automatic)
- **Images refresh automatically every 24 hours**
- Cache keys include today's date
- Old images are automatically replaced with fresh ones
- **You don't need to do anything!**

### 2️⃣ **Pull-to-Refresh** (Manual - When Needed)
When you update something in WordPress and want to see it **immediately**:

1. **Open the app**
2. **Go to Home screen**
3. **Pull down** from the top (swipe down)
4. **Release** when you see the loading indicator
5. ✅ **Fresh data loads with cleared cache!**

This will:
- Clear ALL cached images
- Reload birthday data from WordPress
- Reload news from WordPress
- Show your latest changes immediately

---

## 📱 **How to Install the New Version**

### **Step 1: Copy APK to Phone**
Transfer the new APK:
```
c:\salesianprovince\build\app\outputs\flutter-apk\app-release.apk
```

### **Step 2: Install on Phone**
1. Open the APK file on your phone
2. Tap **"Install"** or **"Update"**
3. If asked, enable "Install from unknown sources"
4. Installation complete!

### **Step 3: Test It**
1. **Open the app**
2. **Pull down** on home screen to refresh
3. **Check:** Do you see the latest birthdays with correct photos?

---

## 🎯 **How It Works**

### **Behind the Scenes:**

#### **Automatic Daily Refresh**
```
Image Cache Key = URL + Current Date (YYYY-MM-DD)

Example:
- Today: image-url-2026-01-21
- Tomorrow: image-url-2026-01-22  ← NEW cache key, so downloads fresh image!
```

This means:
- ✅ Every day at midnight, images automatically get new cache keys
- ✅ Next time the app loads, it downloads fresh images
- ✅ No manual intervention needed!

#### **Pull-to-Refresh**
When you pull down:
```
1. Clears entire image cache
2. Generates new widget keys → Forces data reload
3. Fetches fresh data from WordPress REST API
4. Downloads fresh images (cache is empty)
```

---

## 🔧 **Updating Content in WordPress**

### **Option A: Changes Appear Within 24 Hours (Automatic)**
1. Update birthday/news in WordPress
2. **Wait up to 24 hours**
3. Images auto-refresh when cache expires

### **Option B: Immediate Update (Manual Refresh)**
1. Update birthday/news in WordPress
2. **Open app → Pull down to refresh**
3. ✅ Changes appear immediately!

---

## ⚡ **Quick Test Scenario**

Let's test if auto-sync works:

### **Test 1: Change Birthday Photo**
1. **WordPress:** Edit a birthday → Change featured image → Update
2. **App:** Open app → Pull down to refresh
3. **Expected:** New photo appears immediately! ✅

### **Test 2: Add New Birthday**
1. **WordPress:** Add new birthday → Fill all fields → Publish
2. **App:** Open app → Pull down to refresh
3. **Expected:** New birthday appears in carousel! ✅

### **Test 3: Daily Auto-Refresh**
1. **Today:** Note which image is showing for a birthday
2. **WordPress:** Change the featured image
3. **Tomorrow:** Open the app (without manual refresh)
4. **Expected:** New image loads automatically! ✅

---

## 🐛 **Troubleshooting**

### **Images Still Not Updating?**

#### **Check 1: Is the birthday Published?**
- Go to WordPress → Birthdays → All Birthdays
- Status should be **"Published"** (not Draft)

#### **Check 2: Did you set Featured Image?**
- Edit the birthday
- Look at right sidebar → "Featured Image"
- Should show an image thumbnail
- If not, click "Set featured image" and add one

#### **Check 3: Test the API**
Open in browser:
```
https://donboscoguwahati.org/wp-json/wp/v2/birthdays?_embed=true
```

Look for `"_embedded"` → `"wp:featuredmedia"` → `"source_url"`

Should show something like:
```json
"_embedded": {
  "wp:featuredmedia": [{
    "source_url": "https://donboscoguwahati.org/wp-content/uploads/2026/01/photo.jpg"
  }]
}
```

#### **Check 4: Clear App Data (Nuclear Option)**
If nothing works:
1. Long press app icon
2. App Info → Storage
3. **Clear Data** (NOT just cache)
4. Open app fresh

---

## 📊 **Cache Behavior Summary**

| Action | Cache Cleared? | Data Reloaded? | Images Refreshed? |
|--------|---------------|----------------|-------------------|
| **App Launch** | ❌ No | ✅ Yes | ⏱️ If expired |
| **Pull to Refresh** | ✅ Yes | ✅ Yes | ✅ Yes |
| **Next Day (auto)** | ⏱️ Expired | ✅ Yes | ✅ Yes |
| **Close/Reopen** | ❌ No | ✅ Yes | ⏱️ If expired |

---

## ✅ **Best Practices**

### **For Content Managers:**
1. **Always use Featured Images** for birthdays
2. **Publish (don't save as Draft)** when ready
3. **Use good quality images** (at least 400x400px)
4. **After big updates:** Tell app users to "Pull to Refresh"

### **For App Users:**
1. **Open app daily** to get automatic updates
2. **Pull down to refresh** when you know something changed
3. **Check internet connection** if data doesn't load

---

## 🎉 **You're All Set!**

Your app now syncs automatically with these improvements:

✅ **Daily auto-refresh** - Images update every 24 hours  
✅ **Pull-to-refresh** - Instant updates when needed  
✅ **Cache management** - Old images cleaned automatically  
✅ **Optimized loading** - Faster with smart caching  

**No more manual cache clearing needed!** 🚀

---

## 📞 **Need Help?**

- **WordPress content not showing?** → Check `WORDPRESS_SETUP.md`
- **API issues?** → Check `WORDPRESS_INTEGRATION_README.md`
- **Quick troubleshooting?** → Check `QUICKSTART.md`

---

**Last Updated:** January 21, 2026  
**App Version:** 1.0.0  
**Requires:** Internet connection for updates
