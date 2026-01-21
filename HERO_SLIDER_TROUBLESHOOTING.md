# 🐛 Hero Slider Not Showing - Troubleshooting

## ✅ **API Works** | ❌ **App Shows Old Slides**

You've confirmed the API is working, which means WordPress is configured correctly. The issue is with the app.

---

## 🎯 **Most Likely Causes**

### **1. Using OLD APK** (Most Common!)

**Problem:** The old APK doesn't have hero slider support yet.

**Solution:** Install the NEW APK (74.7MB) that I just built.

**How to Check:**
- Old APK: ~73.1MB
- New APK: ~74.7MB

**Action:**
1. Delete old app from phone
2. Install new APK from:
   ```
   c:\salesianprovince\build\app\outputs\flutter-apk\app-release.apk
   ```
3. Open app - hero sliders should load!

---

### **2. Need to Refresh** (Easy Fix!)

**Problem:** App is showing cached data.

**Solution:** Pull down to refresh.

**How:**
1. Open the app
2. Go to home screen
3. **Pull down** from the top
4. Release when you see loading indicator
5. Wait for refresh to complete
6. ✅ New slides should appear!

---

### **3. Featured Images Not Set** (Check WordPress)

**Problem:** Slides don't have featured images.

**How to Check:**
1. WordPress → Hero Carousel → All Hero Slides
2. Look for image thumbnail next to each slide
3. If no thumbnail → Featured image missing!

**Solution:**
1. Edit the slide
2. Right sidebar → **Set Featured Image**
3. Upload image (1920x1080)
4. Click **Update**
5. Refresh app

---

### **4. Slides are DRAFT** (Not Published)

**Problem:** Slides saved as drafts instead of published.

**How to Check:**
1. WordPress → Hero Carousel → All Hero Slides
2. Check status column
3. Should say **"Published"** (not "Draft")

**Solution:**
1. Edit the slide
2. Right sidebar → Change status to **"Published"**
3. Click **Publish** button
4. Refresh app

---

## 🚀 **Step-by-Step Solution**

### **Step 1: Verify WordPress Setup**

**Check your API response:**
```
https://donboscoguwahati.org/wp-json/wp/v2/hero_sliders?_embed=true
```

**What to look for:**
```json
[
  {
    "id": 123,
    "status": "publish",  ← Should be "publish"
    "title": {"rendered": "..."},
    "acf": {
      "slide_title": "Your Title",
      "slide_subtitle": "Your Subtitle",
      "button_text": "Button",
      "button_action": "/news-screen",
      "slide_order": 0
    },
    "_embedded": {
      "wp:featuredmedia": [{  ← Should have this!
        "source_url": "https://...image.jpg"
      }]
    }
  }
]
```

**✅ Good Signs:**
- Array has items: `[{...}]`
- Status is "publish"
- `_embedded.wp:featuredmedia` exists
- `source_url` has image URL

**❌ Bad Signs:**
- Empty array: `[]` → No published slides
- Missing `_embedded` → Featured image not set
- Status is "draft" → Not published

---

### **Step 2: Install NEW APK**

**CRITICAL:** You MUST use the new APK!

**The new APK (74.7MB) has:**
- ✅ Hero slider fetching from WordPress
- ✅ Loading states
- ✅ Fallback handling

**The old APK (73.1MB) has:**
- ❌ Only hardcoded placeholder slides
- ❌ No WordPress integration for hero sliders

**How to Install:**

1. **On your computer:**
   - Navigate to: `c:\salesianprovince\build\app\outputs\flutter-apk\`
   - Find: `app-release.apk` (74.7MB)
   - Transfer to phone (USB, cloud, email, etc.)

2. **On your phone:**
   - Find the APK file
   - Tap to install
   - If prompted, allow "Install from unknown sources"
   - **Install** (it will replace the old version)

3. **Open the app**
   - Fresh installation loads data automatically
   - If not, pull down to refresh

---

### **Step 3: Force Refresh in App**

After installing new APK:

1. **Open the app**
2. **Go to home screen** (first tab)
3. **Pull down from the top** (swipe down)
4. **Release** when you see the loading indicator
5. **Wait** 2-3 seconds for refresh to complete
6. **Check hero carousel** at the top

**What happens during refresh:**
- ✅ Clears all cached images
- ✅ Reloads data from WordPress API
- ✅ Downloads fresh images
- ✅ Rebuilds widgets

---

### **Step 4: Clear App Data (Nuclear Option)**

If Steps 1-3 don't work:

1. **Long press** app icon on phone
2. Tap **"App Info"** or ⓘ icon
3. Tap **"Storage"**
4. Tap **"Clear Data"** (NOT just Clear Cache)
5. Confirm
6. **Open app** again
7. Fresh start - should load WordPress slides!

---

## 📊 **Diagnostic Checklist**

Work through this checklist:

### **WordPress Side:**
- [ ] Hero slider plugin is active
- [ ] At least 1 hero slide exists
- [ ] Slides are **Published** (not Draft)
- [ ] Each slide has **Featured Image** set
- [ ] Featured images are accessible (not private)
- [ ] API endpoint works: `/wp-json/wp/v2/hero_sliders?_embed=true`
- [ ] API shows slides with `_embedded.wp:featuredmedia`

### **App Side:**
- [ ] Using **NEW APK (74.7MB)** - NOT old one!
- [ ] App is installed properly
- [ ] Phone has internet connection
- [ ] Pulled down to refresh on home screen
- [ ] Waited 3-5 seconds for refresh
- [ ] Tried clearing app data

---

## 🔍 **Verify Which APK You're Using**

### **Method 1: File Size**
When you installed the APK, was it:
- ❌ **73.1MB** → Old version (no hero slider support)
- ✅ **74.7MB** → New version (has hero slider support)

### **Method 2: Check Build Date**
1. Go to app-release.apk file on computer
2. Right-click → Properties
3. Check "Date Modified"
4. Should be: **January 21, 2026** (today)

### **Method 3: Test in App**
The new version should:
- Show loading indicator when opening (for hero carousel)
- Pull-to-refresh should work
- If API has slides, they should load

Old version will:
- Always show the same 3 placeholder slides
- Never change regardless of WordPress content

---

## 🎯 **Most Common Issue & Solution**

### **Issue: Using Old APK**

**90% of the time**, this is the problem!

**Why it happens:**
- You already had the app installed
- New APK doesn't auto-update
- Old version still on phone

**Definitive Solution:**

```bash
# 1. Uninstall old app
Phone → Long press app → Uninstall → Confirm

# 2. Install new APK
Transfer: c:\salesianprovince\build\app\outputs\flutter-apk\app-release.apk
Size: 74.7MB (VERIFY THIS!)
Install on phone

# 3. Open app
First launch will fetch from WordPress
You should see your slides!

# 4. If not, pull down to refresh
Swipe down on home screen → Release
```

---

## 🧪 **Test Step-by-Step**

Follow this **exact sequence**:

### **Test 1: Verify API (WordPress)**

1. Open browser on phone or computer
2. Go to:
   ```
   https://donboscoguwahati.org/wp-json/wp/v2/hero_sliders?_embed=true
   ```
3. **Expected:** JSON array with your slides
4. **If empty:** Add slides in WordPress first!

### **Test 2: Verify APK Version**

1. Check file size of `app-release.apk`
2. **Must be:** 74.7MB
3. **If not:** You have wrong version! Use latest.

### **Test 3: Fresh Install**

1. Uninstall current app completely
2. Install new APK (74.7MB)
3. Open app
4. Wait for home screen to load
5. **Check:** Hero carousel should fetch from WordPress

### **Test 4: Force Refresh**

1. In app, go to home screen
2. Pull down (swipe down from top)
3. Release when you see indicator
4. Wait 3-5 seconds
5. **Check:** Hero carousel updates

### **Test 5: Check Console/Logs**

If you have Flutter development tools:
```bash
flutter run --release
```
Check console for errors like:
- "Error fetching hero sliders"
- Network errors
- JSON parsing errors

---

## 💡 **Quick Fixes**

### **Fix 1: Complete Reinstall**
```
1. Delete app from phone
2. Transfer new APK (74.7MB) to phone
3. Install
4. Open
5. Pull to refresh
```

### **Fix 2: Check Slide Order**
If slides appear but in wrong order:
1. Edit slides in WordPress
2. Check "Display Order" field
3. Set to: 0, 1, 2, 3... (lowest first)
4. Update all slides
5. Refresh app

### **Fix 3: Image URL Issues**
If slides appear but no images:
1. Check Featured Image is set
2. Open image URL in browser
3. Should be accessible (not 404)
4. Re-upload image if broken
5. Update slide

---

## 📞 **Still Not Working?**

### **Share This Info:**

1. **APK Version:**
   - File size: ___ MB
   - Date modified: ___

2. **API Response:**
   - URL: https://donboscoguwahati.org/wp-json/wp/v2/hero_sliders?_embed=true
   - Returns: [ ] Empty array  [ ] Has data

3. **WordPress:**
   - Number of published hero slides: ___
   - Featured images set: [ ] Yes  [ ] No

4. **App Behavior:**
   - Shows: [ ] Old placeholder slides  [ ] Loading indicator  [ ] Nothing

5. **Actions Tried:**
   - [ ] Installed new APK (74.7MB)
   - [ ] Pulled to refresh
   - [ ] Cleared app data
   - [ ] Reinstalled app

---

## ✅ **Success Indicators**

**You'll know it's working when:**

1. **First app launch:**
   - Brief loading indicator appears
   - Hero carousel shows your WordPress images
   - Text matches what you entered in WordPress

2. **Pull to refresh:**
   - Loading indicator appears
   - Carousel updates with latest WordPress content

3. **Slide navigation:**
   - Can swipe between your slides
   - Buttons navigate to correct screens
   - Order matches Display Order in WordPress

---

## 🎉 **Expected Result**

After fixing, you should see:

```
App Home Screen:
┌─────────────────────────────────┐
│ Salesian Province               │
│ Mary Help of Christians         │
│                           [🔔]  │
├─────────────────────────────────┤
│                                 │
│  [YOUR WORDPRESS IMAGE]         │ ← Hero Carousel
│                                 │
│  Your Slide Title               │
│  Your Slide Subtitle            │
│                                 │
│  [ Your Button Text → ]         │
│                                 │
│  ● ○ ○  (slide indicators)     │
├─────────────────────────────────┤
│ ⚡ Flash News                   │
│ ...                             │
└─────────────────────────────────┘
```

**NOT this (old placeholders):**
```
│  [UNSPLASH PLACEHOLDER]         │ ← Old hardcoded
│                                 │
│  Welcome to Our Community       │
│  Serving Northeast India...     │
```

---

## 🚀 **TL;DR - Quick Fix**

```
Problem: API works, but app shows old slides
Solution: 
1. ⚠️ Install NEW APK (74.7MB)!
2. Open app
3. Pull down to refresh
4. ✅ Done!
```

**The #1 issue is using the old APK!** Most users forget to install the updated version.

---

**Check APK size first - if it's not 74.7MB, you're using the wrong version!**
