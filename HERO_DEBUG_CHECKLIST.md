# 🐛 Hero Carousel Debug Checklist

## You Have the RIGHT APK! ✅

**APK Size:** 75MB (system) / 78MB (phone) - This is correct!

**Problem:** App shows old placeholders instead of WordPress slides.

**Reason:** App is falling back to placeholder data because API call fails or returns empty data.

---

## 📋 **Complete Debug Checklist**

Work through each step:

### **✅ Step 1: WordPress Plugin Active**

1. WordPress → Plugins
2. Find "Salesian Province API"
3. Status should be **"Active"** (blue background)

**If not active:**
- Click "Activate"
- Refresh page

---

### **✅ Step 2: Hero Carousel Menu Exists**

1. Check WordPress left sidebar
2. Look for **"Hero Carousel"** menu (images icon)

**If not there:**
- Plugin needs to be re-uploaded
- File: `c:\salesianprovince\wordpress-plugin\salesian-province-api.php`

---

### **✅ Step 3: Slides Exist and Published**

1. WordPress → Hero Carousel → All Hero Slides
2. Count how many slides you have
3. Check each one:

```
Required Status: Published (NOT Draft!)
Required: Featured Image thumbnail visible
Required: At least 1 slide
```

**If no slides:**
- Create at least one slide
- Hero Carousel → Add New

**If slides are Draft:**
- Edit each slide
- Change status to "Published"
- Click "Publish"

---

### **✅ Step 4: Featured Images Set**

1. WordPress → Hero Carousel → All Hero Slides
2. Each slide should show a **thumbnail image** next to the title

**Example of correct setup:**
```
Title              | Image      | Status
──────────────────────────────────────
Home Slide 1       | [📷 thumb] | Published
Home Slide 2       | [📷 thumb] | Published
Home Slide 3       | [📷 thumb] | Published
```

**Example of WRONG setup:**
```
Home Slide 1       | [NO IMAGE] | Published  ← BAD!
```

**To fix missing images:**
1. Edit the slide
2. Right sidebar → "Featured Image"
3. Click "Set featured image"
4. Upload image (1920x1080 recommended)
5. Click "Set featured image"
6. Click "Update"

---

### **✅ Step 5: Test API Endpoint**

Open this URL in your browser:

```
https://donboscoguwahati.org/wp-json/wp/v2/hero_sliders?_embed=true
```

**Expected Good Response:**
```json
[
  {
    "id": 123,
    "date": "2026-01-21T...",
    "status": "publish",
    "title": {
      "rendered": "Home Slide 1"
    },
    "acf": {
      "slide_title": "Don Bosco Guwahati",
      "slide_subtitle": "Province of Mary Help of Christians",
      "button_text": "Learn More",
      "button_action": "/news-screen",
      "slide_order": 0
    },
    "_embedded": {
      "wp:featuredmedia": [
        {
          "id": 456,
          "source_url": "https://donboscoguwahati.org/wp-content/uploads/2026/01/hero-1.jpg",
          "media_details": {
            "sizes": {...}
          }
        }
      ]
    }
  },
  {
    "id": 124,
    ...
  }
]
```

**Bad Response Examples:**

**Empty Array:**
```json
[]
```
→ **Problem:** No published slides found
→ **Fix:** Publish at least one slide in WordPress

**Missing `acf` field:**
```json
[
  {
    "id": 123,
    "title": {...},
    "status": "publish"
    // NO acf field!
  }
]
```
→ **Problem:** Plugin not registering custom fields
→ **Fix:** Re-upload and reactivate plugin

**Missing `_embedded`:**
```json
[
  {
    "id": 123,
    "acf": {...}
    // NO _embedded field!
  }
]
```
→ **Problem:** Missing `?_embed=true` in URL OR no featured image
→ **Fix:** Make sure URL has `?_embed=true` AND featured images are set

**Error Response:**
```json
{
  "code": "rest_no_route",
  "message": "No route was found matching the URL..."
}
```
→ **Problem:** Custom post type not registered in REST API
→ **Fix:** Re-upload plugin, make sure `show_in_rest => true`

---

### **✅ Step 6: Check Slide Order**

1. WordPress → Edit each hero slide
2. Scroll to "Hero Slide Details"
3. Check "Display Order" field

**Correct setup:**
```
Slide 1 → Display Order: 0
Slide 2 → Display Order: 1
Slide 3 → Display Order: 2
```

**Wrong setup:**
```
Slide 1 → Display Order: (blank)  ← BAD!
Slide 2 → Display Order: (blank)  ← BAD!
```

**To fix:**
1. Edit each slide
2. Set "Display Order": 0, 1, 2, 3... (lowest appears first)
3. Update

---

### **✅ Step 7: Force Refresh in App**

After fixing WordPress issues:

1. **Open the app** on your phone
2. **Go to Home screen** (first tab)
3. **Pull down firmly** from the top
4. **Hold for 2 seconds**
5. **Release** when you see loading indicator
6. **Wait 5 seconds** for data to load
7. **Check hero carousel**

**What should happen:**
- Loading indicator appears
- Hero carousel updates
- Your WordPress images appear
- Your text shows up

**If still showing old content:**
- Try pulling down 2-3 times
- Wait 10 seconds between each refresh

---

### **✅ Step 8: Clear App Cache**

If Step 7 doesn't work:

1. **Phone Settings** → **Apps**
2. Find **"Salesian Province"** app
3. Tap **"Storage"**
4. Tap **"Clear Cache"** (not Clear Data yet)
5. **Open app** again
6. **Pull down to refresh**

---

### **✅ Step 9: Clear App Data (Nuclear)**

If nothing else works:

1. **Phone Settings** → **Apps**
2. Find **"Salesian Province"** app
3. Tap **"Storage"**
4. Tap **"Clear Data"** (this resets everything)
5. Confirm
6. **Open app** again
7. Wait for home screen to load
8. Should fetch fresh from WordPress

---

### **✅ Step 10: Complete Reinstall**

Last resort:

1. **Uninstall app** from phone completely
2. **Transfer APK** again (75MB file)
3. **Install** fresh
4. **Open app**
5. **Pull down to refresh**

---

## 🔍 **Debugging Output**

### **Fill this out and share:**

```
WordPress:
- Hero Carousel menu visible: [ ] Yes [ ] No
- Number of slides created: ___
- Number Published (not Draft): ___
- Featured images set on all: [ ] Yes [ ] No
- Display Order set on all: [ ] Yes [ ] No

API Test:
- URL: https://donboscoguwahati.org/wp-json/wp/v2/hero_sliders?_embed=true
- Returns: [ ] Empty array []
           [ ] Has data with items
           [ ] Error message
           [ ] Something else
- Number of items in response: ___
- Each item has "acf" field: [ ] Yes [ ] No
- Each item has "_embedded.wp:featuredmedia": [ ] Yes [ ] No

App:
- APK size on computer: ___ MB
- APK size on phone: ___ MB
- App shows: [ ] Old placeholder content
             [ ] Loading indicator
             [ ] Nothing
             [ ] WordPress content (GOOD!)
- Pulled down to refresh: [ ] Yes [ ] No
- Cleared cache: [ ] Yes [ ] No
- Reinstalled app: [ ] Yes [ ] No
```

---

## 📱 **Common Issue: WordPress Slides Not Published**

### **Symptoms:**
- API returns empty array `[]`
- App shows old placeholder content
- WordPress has slides but they're Draft

### **Visual Check:**

**BAD - Slide is Draft:**
```
WordPress → Hero Carousel → All Hero Slides

Title         | Status    | Date
─────────────────────────────────
Home Slide 1  | Draft     | 2026-01-21  ← Won't show in app!
```

**GOOD - Slide is Published:**
```
Title         | Status      | Date
─────────────────────────────────
Home Slide 1  | Published   | 2026-01-21  ← Will show in app!
```

### **How to Publish:**

1. **Hover over the Draft slide**
2. Click **"Quick Edit"**
3. **Status dropdown** → Select **"Published"**
4. Click **"Update"**

Or:

1. Click **"Edit"** on the slide
2. **Top right** → Status shows "Draft"
3. Click **"Edit"** next to status
4. Select **"Published"**
5. Click **"Publish"** button

---

## 🎯 **Most Likely Issues (90% of cases)**

### **1. Slides are Draft (60%)**
→ Change status to Published

### **2. Featured Images Not Set (25%)**
→ Set featured image on each slide

### **3. Didn't Pull to Refresh (10%)**
→ Pull down on home screen in app

### **4. Plugin Not Active (5%)**
→ Activate plugin in WordPress

---

## 🔧 **Quick Fix Script**

Try this sequence:

```
1. WordPress → Hero Carousel → All Hero Slides
2. For each slide:
   a. Edit
   b. Verify Featured Image is set (right sidebar)
   c. Change Status to "Published"
   d. Verify Display Order is set (0, 1, 2...)
   e. Click "Update"

3. Test API:
   Open: https://donboscoguwahati.org/wp-json/wp/v2/hero_sliders?_embed=true
   Should show array with your slides

4. In app:
   a. Open app
   b. Go to Home screen
   c. Pull down HARD and release
   d. Wait 5 seconds
   e. Check hero carousel

5. If still not working:
   a. Settings → Apps → Salesian Province
   b. Storage → Clear Data
   c. Open app fresh
```

---

## ✅ **Success Indicators**

**You know it's working when:**

1. **API Test:**
   ```
   https://...hero_sliders?_embed=true
   Returns array with items ✓
   Each has "acf" field ✓
   Each has "_embedded.wp:featuredmedia" ✓
   ```

2. **App Behavior:**
   ```
   Pull to refresh → Loading indicator appears ✓
   Hero carousel updates ✓
   Shows YOUR images (not placeholders) ✓
   Shows YOUR text ✓
   Can swipe between slides ✓
   ```

---

## 📞 **Still Not Working?**

If you've done ALL the steps above and it still shows old content:

**Share this info:**

1. Screenshot of "All Hero Slides" page in WordPress
2. Copy/paste the full API response from:
   `https://donboscoguwahati.org/wp-json/wp/v2/hero_sliders?_embed=true`
3. Screenshot of the app home screen
4. Confirm you did:
   - [ ] Slides are Published
   - [ ] Featured images set
   - [ ] API returns data
   - [ ] Pulled down to refresh
   - [ ] Cleared app data

---

**Most common fix: Just change slide status from "Draft" to "Published" in WordPress!** 🚀
