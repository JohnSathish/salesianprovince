# 🖼️ Hero Carousel Images Guide

## 📸 **Managing Hero Banner Images**

The **Hero Carousel** is the large, auto-sliding banner at the top of your home screen.

---

## 📐 **Current Dimensions**

### **Carousel Size:**
- **Height:** `50.h` (50% of screen height) ≈ **400-500 pixels** on most phones
- **Width:** `90.w` (90% of screen width) ≈ **350-400 pixels** on most phones
- **Aspect Ratio:** Approximately **16:9** (landscape)

### **Recommended Image Specs:**

| Property | Recommended | Minimum |
|----------|-------------|---------|
| **Width** | 1920px | 1280px |
| **Height** | 1080px | 720px |
| **Aspect Ratio** | 16:9 | 16:9 |
| **Format** | JPG or PNG | JPG/PNG |
| **File Size** | < 500KB | < 1MB |
| **Orientation** | Landscape | Landscape |

---

## 🎨 **Current Hero Images**

Right now, your app uses **3 placeholder images from Unsplash**:

1. **"Welcome to Our Community"**
   - Statue of Mary with baby Jesus
   - https://images.unsplash.com/photo-1603234052736-3eaedbf2ae2c

2. **"Join Our Mission"**
   - Gothic cathedral interior
   - https://images.unsplash.com/photo-1618508710394-d7790589ab8a

3. **"Spiritual Growth"**
   - Open Bible with rosary and cross
   - https://images.unsplash.com/photo-1679891983964-c7544b221dcf

---

## ✏️ **How to Add/Remove/Edit Hero Images**

### **Option A: Use Your Own Images (Recommended)**

#### **Step 1: Prepare Your Images**

1. **Take/collect photos** of your province:
   - Don Bosco statue
   - Your church/chapel
   - Community events
   - Students/youth activities
   - Province landmarks

2. **Resize them to 1920x1080** using:
   - **Online:** https://www.iloveimg.com/resize-image
   - **Photoshop/GIMP:** Export → 1920x1080
   - **Canva:** Create → Custom Size → 1920x1080

3. **Optimize file size** (compress to < 500KB):
   - **Online:** https://tinypng.com/
   - Or use image editing tools

4. **Upload to your WordPress Media Library:**
   - WordPress Admin → Media → Add New
   - Upload all hero images
   - Copy the **image URL** for each

#### **Step 2: Update the Code**

Open this file:
```
c:\salesianprovince\lib\presentation\home_screen\widgets\hero_carousel_widget.dart
```

Find this section (around line 19):
```dart
final List<Map<String, dynamic>> _heroImages = [
  {
    "image": "https://images.unsplash.com/photo-1603234052736-3eaedbf2ae2c",
    "semanticLabel": "Statue of Mary holding baby Jesus...",
    "title": "Welcome to Our Community",
    "subtitle": "Serving Northeast India with Faith",
    "ctaText": "Learn More",
    "ctaRoute": "/about-screen",
  },
  // ... more images
];
```

#### **Step 3: Replace with Your Images**

**Example - Replace first image:**

```dart
final List<Map<String, dynamic>> _heroImages = [
  {
    "image": "https://donboscoguwahati.org/wp-content/uploads/2026/01/hero-donbosco.jpg",
    "semanticLabel": "Don Bosco Guwahati Province building",
    "title": "Don Bosco Guwahati",
    "subtitle": "Province of Mary Help of Christians",
    "ctaText": "Explore",
    "ctaRoute": "/about-screen",
  },
  {
    "image": "https://donboscoguwahati.org/wp-content/uploads/2026/01/hero-youth.jpg",
    "semanticLabel": "Students at Don Bosco school",
    "title": "Empowering Youth",
    "subtitle": "Education & Formation",
    "ctaText": "Learn More",
    "ctaRoute": "/events-screen",
  },
  {
    "image": "https://donboscoguwahati.org/wp-content/uploads/2026/01/hero-chapel.jpg",
    "semanticLabel": "Chapel interior with altar",
    "title": "Faith & Community",
    "subtitle": "Guided by Don Bosco's Spirit",
    "ctaText": "Join Us",
    "ctaRoute": "/events-screen",
  },
];
```

---

### **Option B: Fetch from WordPress (Advanced)**

Instead of hardcoding, you can fetch hero images from WordPress!

#### **Step 1: Create a "Hero Slider" Custom Post Type**

In your WordPress plugin, add support for a "Hero Slider" post type where you can manage images from WordPress admin.

#### **Step 2: Update Widget to Fetch from API**

I can help you implement this if needed! It would work like the Birthday and News widgets.

**Benefits:**
- ✅ Manage images from WordPress admin (no code changes)
- ✅ Add/remove images easily
- ✅ Change text without rebuilding app
- ✅ Schedule different images for different times

**Let me know if you want this feature!**

---

## 🎯 **Customization Options**

### **Change Carousel Height**

Find this line (around line 62):
```dart
height: 50.h,  // 50% of screen height
```

**Options:**
```dart
height: 40.h,  // Smaller (40%)
height: 60.h,  // Larger (60%)
height: 450,   // Fixed height (450 pixels)
```

### **Change Auto-Play Speed**

```dart
autoPlayInterval: const Duration(seconds: 4),  // Change to 3, 5, 6, etc.
```

### **Disable Auto-Play**

```dart
autoPlay: false,  // Change from true to false
```

### **Change Number of Visible Cards**

```dart
viewportFraction: 0.9,  // 90% width (change to 0.8, 1.0, etc.)
```

---

## 📝 **Adding More Images**

### **Add a 4th Image:**

Just add another item to the list:

```dart
final List<Map<String, dynamic>> _heroImages = [
  {
    "image": "URL_1",
    // ... details ...
  },
  {
    "image": "URL_2",
    // ... details ...
  },
  {
    "image": "URL_3",
    // ... details ...
  },
  // ADD THIS:
  {
    "image": "https://donboscoguwahati.org/wp-content/uploads/2026/01/hero-4.jpg",
    "semanticLabel": "Description of image for accessibility",
    "title": "Fourth Slide Title",
    "subtitle": "Subtitle here",
    "ctaText": "Button Text",
    "ctaRoute": "/news-screen",  // Where button goes
  },
];
```

**You can add as many as you want!** The carousel will automatically adjust.

---

## 🗑️ **Removing Images**

### **To Remove an Image:**

Simply delete the entire block:

```dart
// DELETE THIS ENTIRE BLOCK to remove one image:
{
  "image": "...",
  "semanticLabel": "...",
  "title": "...",
  "subtitle": "...",
  "ctaText": "...",
  "ctaRoute": "...",
},
```

**Make sure to:**
- ✅ Keep at least 1 image
- ✅ Don't leave a trailing comma after the last item

---

## 🎨 **Image Properties Explained**

```dart
{
  // 🖼️ IMAGE URL (required)
  "image": "https://your-image-url.com/image.jpg",
  
  // ♿ ACCESSIBILITY (required)
  // Describes the image for screen readers
  "semanticLabel": "Detailed description of what's in the image",
  
  // 📝 TITLE (displayed on image)
  "title": "Main Heading Text",
  
  // 📄 SUBTITLE (displayed below title)
  "subtitle": "Secondary text / description",
  
  // 🔘 BUTTON TEXT
  "ctaText": "Learn More",  // What the button says
  
  // 🔗 BUTTON ACTION
  "ctaRoute": "/news-screen",  // Where button navigates
  
  // Available routes:
  // "/news-screen"
  // "/events-screen"
  // "/photo-gallery-screen"
  // "/notifications-screen"
  // "/profile-screen"
}
```

---

## 🖼️ **Image Sources**

### **Where to Get Hero Images:**

1. **Your Own Photos:**
   - Province buildings
   - Events and celebrations
   - Community activities
   - Important landmarks

2. **WordPress Media Library:**
   - Upload to WordPress
   - Use the direct URL
   - Benefits: Easy to manage, no external dependencies

3. **Professional Photos:**
   - Hire a photographer
   - Use existing province archives
   - Get permission if using copyrighted images

4. **Stock Photos (Free):**
   - Unsplash (https://unsplash.com) - Currently used
   - Pexels (https://pexels.com)
   - Pixabay (https://pixabay.com)
   - **License:** Free for commercial use

---

## 📱 **Testing Changes**

After editing the hero images:

### **Step 1: Save the File**
Save `hero_carousel_widget.dart`

### **Step 2: Hot Reload (During Development)**
```bash
# If app is running:
Press 'r' in terminal for hot reload
Or press 'R' for hot restart
```

### **Step 3: Full Rebuild (For Release)**
```bash
flutter build apk --release
```

### **Step 4: Test on Phone**
- Install new APK
- Open app
- Check home screen
- Images should auto-slide every 4 seconds

---

## 🎬 **Carousel Behavior**

### **Current Settings:**

| Feature | Setting | Description |
|---------|---------|-------------|
| **Auto-play** | ✅ Enabled | Images slide automatically |
| **Interval** | 4 seconds | Time between slides |
| **Animation** | 800ms | Smooth transition |
| **Enlarge center** | ✅ Yes | Current image is bigger |
| **Page indicators** | ✅ Yes | Dots at bottom |
| **Swipe gesture** | ✅ Yes | Manually swipe to change |

---

## 🔧 **Advanced: Fetch from WordPress**

If you want to manage hero images from WordPress admin:

### **Step 1: I'll Create a Custom Post Type**

Add "Hero Sliders" to your WordPress plugin with these fields:
- Featured Image (the hero image)
- Title
- Subtitle
- Button Text
- Button Link

### **Step 2: Update Flutter Widget**

Change widget to fetch from:
```
https://donboscoguwahati.org/wp-json/wp/v2/hero_sliders?_embed=true
```

### **Benefits:**
✅ No code changes for new images  
✅ Manage from WordPress admin  
✅ Change anytime without rebuilding app  
✅ Schedule images for specific dates  

**Want me to implement this?** Let me know!

---

## ✅ **Quick Start Checklist**

To update hero images right now:

- [ ] Upload your images to WordPress Media Library
- [ ] Copy the image URLs
- [ ] Open `hero_carousel_widget.dart`
- [ ] Replace the `"image"` URLs with your own
- [ ] Update `"title"` and `"subtitle"` text
- [ ] Update `"semanticLabel"` descriptions
- [ ] Save the file
- [ ] Rebuild: `flutter build apk --release`
- [ ] Install and test on phone

---

## 🎯 **Example: Full Custom Hero Slider**

```dart
final List<Map<String, dynamic>> _heroImages = [
  {
    "image": "https://donboscoguwahati.org/wp-content/uploads/2026/01/province-building.jpg",
    "semanticLabel": "Don Bosco Guwahati Province building exterior with blue sky",
    "title": "Don Bosco Guwahati",
    "subtitle": "Province of Mary Help of Christians",
    "ctaText": "About Us",
    "ctaRoute": "/news-screen",
  },
  {
    "image": "https://donboscoguwahati.org/wp-content/uploads/2026/01/students-class.jpg",
    "semanticLabel": "Students learning in Don Bosco school classroom",
    "title": "Education for All",
    "subtitle": "Empowering Youth Across Northeast India",
    "ctaText": "Our Schools",
    "ctaRoute": "/events-screen",
  },
  {
    "image": "https://donboscoguwahati.org/wp-content/uploads/2026/01/community-prayer.jpg",
    "semanticLabel": "Community members gathered for prayer in chapel",
    "title": "Faith & Community",
    "subtitle": "Following the Spirit of Don Bosco",
    "ctaText": "Join Us",
    "ctaRoute": "/events-screen",
  },
  {
    "image": "https://donboscoguwahati.org/wp-content/uploads/2026/01/youth-activities.jpg",
    "semanticLabel": "Young people participating in sports and activities",
    "title": "Youth Development",
    "subtitle": "Building Tomorrow's Leaders",
    "ctaText": "Get Involved",
    "ctaRoute": "/events-screen",
  },
];
```

---

## 📞 **Need Help?**

Questions about:
- **Image sizing?** → Use 1920x1080, compress to < 500KB
- **Adding more images?** → Just add more items to the list
- **WordPress integration?** → Let me know, I can implement it!
- **Carousel not working?** → Check for syntax errors (commas, brackets)

---

**Transform your hero carousel with your own beautiful province images!** 📸✨
