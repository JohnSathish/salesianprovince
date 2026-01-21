# 🖼️ Hero Carousel - WordPress Control Panel

## ✅ **NEW FEATURE: Manage Hero Images from WordPress!**

You can now **upload and manage hero carousel images** directly from your WordPress admin panel - **no code changes needed**!

---

## 🎉 **What's New?**

### **Before:**
- ❌ Had to edit Flutter code to change images
- ❌ Needed to rebuild app every time
- ❌ Required technical knowledge

### **Now:**
- ✅ Upload images from WordPress admin
- ✅ Change text, buttons, order anytime
- ✅ No code changes needed
- ✅ Changes appear in app immediately (after refresh)

---

## 📱 **Accessing Hero Carousel**

### **Option 1: From Mobile App Control Panel**

1. **Log into WordPress:** https://donboscoguwahati.org/wp-admin/
2. **Click "Mobile App"** in left sidebar (smartphone icon)
3. **Find "Managing Hero Carousel" section**
4. **Click "Add New Hero Slide"**

### **Option 2: Direct Access**

1. **Log into WordPress**
2. **Click "Hero Carousel"** in left sidebar (images icon)
3. **Click "Add New"**

---

## ➕ **Adding a New Hero Slide**

### **Step 1: Create New Slide**

1. Go to **Hero Carousel → Add New**
2. You'll see the hero slide editor

### **Step 2: Set Reference Name** (Internal Use Only)

- **Title Field:** Enter a reference name
- Examples: "Home Slide 1", "Welcome Banner", "Province Building"
- **Note:** This is for your reference only, not shown in app

### **Step 3: Upload Hero Image** ⭐ Most Important!

1. **Look at right sidebar** → Find **"Featured Image"**
2. **Click "Set featured image"**
3. **Upload your image:**
   - **Recommended size:** 1920x1080 pixels
   - **Minimum size:** 1280x720 pixels
   - **Aspect ratio:** 16:9 (landscape)
   - **Format:** JPG or PNG
   - **File size:** Under 500KB (compress if needed)

4. **Click "Set featured image"**

### **Step 4: Fill Hero Slide Details** (Below the editor)

#### **Slide Title** (Required)
- Main heading text displayed on the slide
- Example: "Welcome to Don Bosco Guwahati"
- Keep it under 50 characters for best display

#### **Slide Subtitle** (Required)
- Secondary text below the title
- Example: "Province of Mary Help of Christians"
- Keep it under 80 characters

#### **Button Text** (Optional)
- Text on the button
- Examples: "Learn More", "Explore", "Join Us", "Get Involved"
- Default: "Learn More"

#### **Button Action** (Optional)
- Where the button takes users
- Options:
  - **News Screen** - View all news
  - **Events Screen** - View events
  - **Notifications Screen** - View circulars
  - **Photo Gallery** - View photos
  - **Profile Screen** - User profile
  - **No Action** - Button does nothing (just shows text)

#### **Display Order** (Required)
- Controls the order of slides
- **Lower numbers appear first**
- Examples:
  - Slide Order `0` → Shows first
  - Slide Order `1` → Shows second
  - Slide Order `2` → Shows third
- You can use any numbers (0, 5, 10, 100, etc.)

### **Step 5: Publish**

1. **Review all fields**
2. **Make sure Featured Image is set** ⭐
3. **Click "Publish" button** (top right)
4. ✅ **Done!** Slide will appear in the app

---

## 📝 **Complete Example**

Let's create a hero slide for your province building:

```
┌─────────────────────────────────────────────┐
│ TITLE (reference):                          │
│ "Don Bosco Guwahati Building"              │
├─────────────────────────────────────────────┤
│ FEATURED IMAGE:                             │
│ [Upload: province-building.jpg]             │
│ (1920x1080, landscape photo)                │
├─────────────────────────────────────────────┤
│ HERO SLIDE DETAILS:                         │
│                                             │
│ Slide Title:                                │
│ "Don Bosco Guwahati"                       │
│                                             │
│ Slide Subtitle:                             │
│ "Province of Mary Help of Christians"       │
│                                             │
│ Button Text:                                │
│ "About Us"                                  │
│                                             │
│ Button Action:                              │
│ [News Screen]                               │
│                                             │
│ Display Order:                              │
│ 0                                           │
└─────────────────────────────────────────────┘
```

**Result in App:**
```
┌───────────────────────────────────────┐
│                                       │
│  [Beautiful building photo]           │
│                                       │
│  Don Bosco Guwahati                   │
│  Province of Mary Help of Christians  │
│                                       │
│  [ About Us → ]                       │
│                                       │
└───────────────────────────────────────┘
```

---

## ✏️ **Editing Existing Slides**

### **To Edit a Slide:**

1. **Go to:** Hero Carousel → All Hero Slides
2. **Hover** over the slide you want to edit
3. **Click "Edit"**
4. **Make changes** to any field
5. **Change the Featured Image** if needed
6. **Click "Update"**
7. ✅ Changes appear in app after refresh!

### **To Change Order:**

1. **Edit the slide**
2. **Change "Display Order" number**
3. **Update**

Example:
- Slide A: Order `0` → Change to `2`
- Slide B: Order `1` → Change to `0`
- **Result:** Slide B now appears first!

---

## 🗑️ **Removing Slides**

### **To Remove a Slide:**

1. **Go to:** Hero Carousel → All Hero Slides
2. **Hover** over the slide
3. **Click "Trash"**
4. ✅ Slide removed from app!

### **To Restore Trashed Slide:**

1. **Click "Trash" tab** (top of list)
2. **Hover** over the slide
3. **Click "Restore"**
4. ✅ Slide is back!

---

## 📊 **Managing Multiple Slides**

### **Recommended Number:**
- **Minimum:** 1 slide
- **Recommended:** 3-5 slides
- **Maximum:** No limit (but keep it reasonable)

### **Best Practices:**

1. **Use consistent image dimensions** (all 1920x1080)
2. **Keep text concise** and readable
3. **Use high-quality images** (not blurry or pixelated)
4. **Set clear display order** (0, 1, 2, 3...)
5. **Test on phone** after adding new slides

### **Example Slide Set:**

```
Slide 1 (Order: 0)
- Image: Province building
- Title: "Don Bosco Guwahati"
- Subtitle: "Province of Mary Help of Christians"
- Button: "About Us" → News Screen

Slide 2 (Order: 1)
- Image: Students in classroom
- Title: "Education for All"
- Subtitle: "Empowering Youth Across Northeast India"
- Button: "Our Schools" → Events Screen

Slide 3 (Order: 2)
- Image: Community prayer
- Title: "Faith & Community"
- Subtitle: "Following the Spirit of Don Bosco"
- Button: "Join Us" → Events Screen
```

---

## 🖼️ **Image Guidelines**

### **Recommended Specifications:**

| Property | Recommended | Minimum | Notes |
|----------|-------------|---------|-------|
| **Width** | 1920px | 1280px | Landscape orientation |
| **Height** | 1080px | 720px | 16:9 aspect ratio |
| **File Format** | JPG | JPG/PNG | JPG for photos, PNG for graphics |
| **File Size** | < 300KB | < 500KB | Compress for faster loading |
| **Quality** | High | Medium | Sharp and clear |

### **Where to Get Images:**

1. **Your Own Photos:**
   - Province buildings and landmarks
   - Community events
   - Students and activities
   - Church/chapel interiors

2. **Professional Photography:**
   - Hire a photographer
   - Use existing province archives

3. **Free Stock Photos:**
   - Unsplash (https://unsplash.com)
   - Pexels (https://pexels.com)
   - Pixabay (https://pixabay.com)

### **Compressing Images:**

If your image is too large:

1. **Go to:** https://tinypng.com/
2. **Upload your image**
3. **Download compressed version**
4. **Upload to WordPress**

---

## 🔄 **How Updates Work**

### **When You Add/Edit a Slide:**

1. **Add or edit slide in WordPress**
2. **Publish/Update**
3. **App users:**
   - **Open app** → Automatically fetches new slides
   - **Or pull down** to refresh → Gets latest immediately
4. ✅ **New slides appear!**

### **Update Timing:**

| Action | When Slides Update |
|--------|-------------------|
| **Open app fresh** | Immediately |
| **Pull to refresh** | Immediately |
| **Already viewing** | Next app launch |
| **Image cache** | 24 hours (or pull to refresh) |

---

## 🎯 **Testing Your Slides**

### **Step 1: Publish Test Slide**

1. Create a new hero slide
2. Upload an image
3. Fill all fields
4. Publish

### **Step 2: Test the API**

Open this URL in your browser:
```
https://donboscoguwahati.org/wp-json/wp/v2/hero_sliders?_embed=true
```

**You should see:**
```json
[
  {
    "id": 123,
    "title": {"rendered": "Your reference name"},
    "acf": {
      "slide_title": "Your main title",
      "slide_subtitle": "Your subtitle",
      "button_text": "Button text",
      "button_action": "/news-screen",
      "slide_order": 0
    },
    "_embedded": {
      "wp:featuredmedia": [{
        "source_url": "https://...your-image.jpg"
      }]
    }
  }
]
```

**If API works** ✅ → App will work!  
**If API is empty** ❌ → Check if slide is Published

### **Step 3: Test in App**

1. **Open the app** (install latest APK)
2. **Home screen** should show your carousel
3. **Swipe left/right** to see all slides
4. **Tap button** to test navigation
5. **Pull down** to refresh if needed

---

## 🐛 **Troubleshooting**

### **Slides Not Appearing in App**

**Problem:** Hero carousel shows old placeholder images

**Solutions:**
1. **Check:** Are slides **Published** (not Draft)?
2. **Check:** Does each slide have a **Featured Image** set?
3. **Pull down** to refresh in app
4. **Test API:** Does https://.../ wp-json/wp/v2/hero_sliders show your slides?
5. **Reinstall latest APK** (74.7MB)

### **Images Not Loading**

**Problem:** Slides appear but images are broken

**Solutions:**
1. **Check:** Is Featured Image set correctly?
2. **Check:** Is image URL accessible in browser?
3. **Try:** Different image (smaller file size)
4. **Pull down** to refresh (clears cache)

### **Wrong Order**

**Problem:** Slides appear in wrong order

**Solution:**
1. **Edit each slide**
2. **Check "Display Order"** numbers
3. **Lower numbers appear first** (0, 1, 2...)
4. **Update** each slide
5. **Refresh app**

### **Button Does Nothing**

**Problem:** Button doesn't navigate when tapped

**Solutions:**
1. **Edit the slide**
2. **Check "Button Action"** is set
3. **Select a valid screen**
4. **Update and test**

---

## 📱 **Mobile App Control Panel**

Your WordPress plugin now shows the Hero Carousel section!

### **To Access:**

1. **Log into WordPress**
2. **Click "Mobile App"** in sidebar (smartphone icon)
3. **Scroll to "Managing Hero Carousel" card**
4. **See instructions and buttons**

### **Quick Actions:**

- **Add New Hero Slide** button → Create new slide
- **View All Hero Slides** button → See all slides
- **Test Hero Sliders API** button → Check if API works

---

## ✅ **Quick Checklist**

To add a new hero slide:

- [ ] Log into WordPress
- [ ] Go to Hero Carousel → Add New
- [ ] Enter reference name in title
- [ ] **Upload Featured Image** (1920x1080) ⭐
- [ ] Fill **Slide Title** (main heading)
- [ ] Fill **Slide Subtitle** (secondary text)
- [ ] Set **Button Text** (e.g., "Learn More")
- [ ] Set **Button Action** (where it goes)
- [ ] Set **Display Order** (0, 1, 2...)
- [ ] **Click Publish**
- [ ] Test API: https://donboscoguwahati.org/wp-json/wp/v2/hero_sliders
- [ ] Open app and pull to refresh
- [ ] Verify slide appears correctly

---

## 🎨 **Design Tips**

### **For Best Results:**

1. **Image Composition:**
   - Keep important content in center
   - Avoid text in photos (you'll add text overlay)
   - Use high contrast images

2. **Text Length:**
   - Title: 30-50 characters max
   - Subtitle: 50-80 characters max
   - Button: 10-20 characters max

3. **Color Contrast:**
   - App adds dark overlay to images
   - White text is always used
   - Choose images that work with dark overlay

4. **Consistency:**
   - Use similar style images
   - Keep text tone consistent
   - Maintain visual brand

---

## 📊 **Examples from Your Site**

Based on your existing WordPress site, here are good slide ideas:

### **Slide 1: Welcome**
- Image: Province headquarters building
- Title: "Don Bosco Guwahati"
- Subtitle: "Province of Mary Help of Christians"
- Button: "Learn More" → News Screen

### **Slide 2: Youth Education**
- Image: Students in classroom/activities
- Title: "Empowering Youth"
- Subtitle: "Education & Formation Across Northeast India"
- Button: "Our Mission" → Events Screen

### **Slide 3: Community**
- Image: Community gathering or prayer
- Title: "Join Our Community"
- Subtitle: "Following the Spirit of Don Bosco"
- Button: "Get Involved" → Events Screen

---

## 🔐 **Permissions**

### **Who Can Manage Hero Carousel:**

- **Administrators** ✅ Full access
- **Editors** ✅ Can add/edit/delete
- **Authors** ⚠️ Limited (can only edit own slides)
- **Contributors** ❌ No access
- **Subscribers** ❌ No access

To change permissions, contact your site administrator.

---

## 📞 **Need Help?**

### **Common Questions:**

**Q: How many slides should I have?**  
A: 3-5 slides is ideal. Too many can be overwhelming.

**Q: Can I schedule slides to appear on specific dates?**  
A: Not yet, but this can be added if needed!

**Q: Do I need to rebuild the app after adding slides?**  
A: **No!** Just publish in WordPress and refresh the app.

**Q: Can I use vertical images?**  
A: No, only horizontal/landscape (16:9). Vertical won't display well.

**Q: How do I change the auto-slide speed?**  
A: Currently fixed at 4 seconds. Can be customized if needed.

---

## 🎉 **You're Ready!**

You can now manage your hero carousel images directly from WordPress - no coding required!

### **Next Steps:**

1. ✅ Install latest APK (74.7MB) on your phone
2. ✅ Log into WordPress
3. ✅ Go to Hero Carousel → Add New
4. ✅ Create your first slide
5. ✅ Open app and see it live!

---

**Last Updated:** January 21, 2026  
**Plugin Version:** 1.0.0  
**Feature:** WordPress-Managed Hero Carousel
