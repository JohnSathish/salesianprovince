# ⚡ Flash News Section - Already Enabled!

## ✅ **Good News!**

Your **Flash News section is already fully functional** and fetching live news from your WordPress site!

---

## 📰 **What is Flash News?**

The **Flash News** section on your home screen shows:
- ✅ **Latest 4 news articles** from WordPress
- ✅ **Auto-refreshing** content from https://donboscoguwahati.org
- ✅ **Featured images** from your WordPress posts
- ✅ **Article titles** and excerpts
- ✅ **Read time** estimation
- ✅ **"NEW" badge** for articles published in last 7 days

---

## 🎯 **How It Works**

### **Data Source:**
```
WordPress REST API
https://donboscoguwahati.org/wp-json/wp/v2/posts
```

### **What It Fetches:**
- Latest 4 published posts
- Featured images
- Post titles
- Excerpts/summaries
- Publication dates
- Author names

### **Updates:**
- ✅ **Automatically** when you publish new WordPress posts
- ✅ **Pull-to-refresh** on home screen
- ✅ **Daily cache refresh** for images

---

## 📱 **Where to See It**

### **In the App:**
1. **Open the app**
2. **Home screen** (first tab)
3. **Scroll down** past the hero carousel
4. **"Flash News" section** with purple icon

### **Layout:**
```
┌─────────────────────────────────┐
│ ⚡ Flash News                   │
│                                 │
│  ┌──────────────────┐          │
│  │ [Image]          │  News 1  │
│  │ Title here...    │  NEW     │
│  │ 3 min read       │          │
│  └──────────────────┘          │
│                                 │
│  ┌──────────────────┐          │
│  │ [Image]          │  News 2  │
│  │ Title...         │          │
│  └──────────────────┘          │
│                                 │
│  ... 2 more articles            │
│                                 │
│  [View All News →]              │
└─────────────────────────────────┘
```

---

## ✏️ **How to Add News**

Just publish posts on WordPress - they appear automatically!

### **Step 1: Create Post in WordPress**

1. **Log in:** https://donboscoguwahati.org/wp-admin/
2. **Posts** → **Add New**
3. **Title:** Your news headline
4. **Content:** Full article text
5. **Featured Image:** Upload a photo (required for good display)
6. **Publish**

### **Step 2: See It in App**

1. **Open the app**
2. **Pull down** to refresh home screen
3. ✅ **Your news appears** in Flash News section!

---

## 🖼️ **Featured Images**

### **Importance:**
Featured images make your news **much more attractive!**

### **Recommended Specs:**
- **Size:** 800x600 pixels minimum
- **Aspect Ratio:** 4:3 or 16:9
- **Format:** JPG or PNG
- **File Size:** < 500KB

### **How to Set:**
1. When editing a post in WordPress
2. Look at **right sidebar**
3. Find **"Featured Image"** section
4. Click **"Set featured image"**
5. Upload or select from media library
6. Click **"Set featured image"**
7. **Publish** the post

---

## 🔄 **Auto-Refresh Behavior**

### **When Flash News Updates:**

| Action | News Reloads? | Images Refresh? |
|--------|---------------|-----------------|
| **Open app** | ✅ Yes | ✅ Yes |
| **Pull to refresh** | ✅ Yes | ✅ Yes (cache cleared) |
| **Next day** | ✅ Yes | ✅ Yes (auto) |
| **Switch tabs** | ❌ No | ❌ No |

---

## 🎨 **Customization Options**

### **Change Number of Articles Shown**

Open this file:
```
c:\salesianprovince\lib\presentation\home_screen\widgets\flash_news_widget.dart
```

Find line 31:
```dart
final postsData = await _wordPressService.fetchPosts(perPage: 4);
```

**Change `4` to any number:**
```dart
perPage: 6,  // Show 6 articles instead of 4
perPage: 3,  // Show only 3 articles
```

### **Change "NEW" Badge Duration**

The "NEW" badge shows for articles published in the last 7 days.

To change this, find `_isRecent()` method in:
```
c:\salesianprovince\lib\models\wordpress_post.dart
```

Around line 130:
```dart
bool _isRecent() {
  final now = DateTime.now();
  final diff = now.difference(date);
  return diff.inDays <= 7;  // Change 7 to 3, 14, etc.
}
```

---

## 📊 **Flash News vs Full News Screen**

### **Flash News Section (Home Screen):**
- ✅ Shows **4 latest articles** (quick glance)
- ✅ Compact cards
- ✅ "View All News" button at bottom
- ✅ Quick access to top stories

### **Full News Screen (News Tab):**
- ✅ Shows **all published articles**
- ✅ Pagination (load more)
- ✅ Search functionality
- ✅ Detailed view
- ✅ Pull-to-refresh

Both sections pull from the same WordPress posts!

---

## 🔧 **Technical Details**

### **API Endpoint:**
```
GET https://donboscoguwahati.org/wp-json/wp/v2/posts?page=1&per_page=4&_embed=true
```

### **Data Fetched:**
```json
{
  "id": 123,
  "title": {"rendered": "News Title"},
  "excerpt": {"rendered": "Summary..."},
  "content": {"rendered": "Full content..."},
  "date": "2026-01-21T10:30:00",
  "_embedded": {
    "wp:featuredmedia": [{
      "source_url": "https://...image.jpg"
    }],
    "author": [{
      "name": "John Doe"
    }]
  }
}
```

### **Flutter Model:**
```dart
WordPressPost.fromJson(data) → converts to app model
.toMap() → converts to widget-friendly format
```

---

## ✅ **Features Included**

### **Currently Working:**

✅ **Auto-fetch** from WordPress  
✅ **Featured images** display  
✅ **"NEW" badge** for recent posts  
✅ **Read time** calculation  
✅ **Tap to read full article**  
✅ **Pull-to-refresh**  
✅ **Fallback content** if API fails  
✅ **Loading states**  
✅ **Error handling**  
✅ **Image caching** (daily refresh)  
✅ **Dark theme** styling  

---

## 🎯 **Best Practices**

### **For Content Managers:**

1. **Always add featured images** to posts
2. **Write compelling titles** (under 60 characters)
3. **Use excerpts** for better summaries
4. **Publish regularly** to keep content fresh
5. **Tag posts** with relevant categories

### **For App Users:**

1. **Pull down** on home screen to get latest news
2. **Tap an article** to read the full story
3. **Tap "View All News"** to see complete archive
4. **Look for "NEW" badge** for latest updates

---

## 🚀 **Testing Flash News**

### **Quick Test:**

1. **WordPress:** Create a new post with featured image → Publish
2. **App:** Open app → Pull down to refresh
3. **Expected:** New post appears in Flash News section ✅

### **What to Check:**

- [ ] Featured image loads correctly
- [ ] Title displays properly
- [ ] "NEW" badge shows (if published today)
- [ ] Read time is accurate
- [ ] Tapping opens full article
- [ ] "View All News" button works

---

## 🎨 **Styling**

### **Current Design:**

- **Background:** Dark gradient (navy to purple)
- **Cards:** White background with shadow
- **Text:** Dark text on white cards
- **Accent:** Purple/pink highlights
- **"NEW" badge:** Bright purple with gradient
- **Images:** Rounded corners, 16:9 aspect ratio

### **Card Layout:**
```
┌───────────────────────────────┐
│ [Featured Image - 16:9]       │
│                               │
│ Article Title (2 lines max)   │
│ Summary text...               │
│                               │
│ Author • 3 min read    [NEW]  │
└───────────────────────────────┘
```

---

## 📈 **Future Enhancements (Optional)**

Want to add more features? I can help implement:

### **Possible Additions:**

1. **Categories filter** - Show only certain post categories
2. **Featured posts** - Pin important announcements at top
3. **Share button** - Share articles to WhatsApp, etc.
4. **Bookmark** - Save articles to read later
5. **Push notifications** - Notify when new article published
6. **Offline reading** - Cache articles for offline access
7. **Search in Flash News** - Quick search within these articles

**Let me know which features you want!**

---

## 🐛 **Troubleshooting**

### **Flash News Shows Demo Content**

**Problem:** Shows placeholder articles instead of real WordPress posts

**Solution:**
1. Check internet connection
2. Verify WordPress posts are **Published** (not Draft)
3. Pull down to refresh
4. Check API: https://donboscoguwahati.org/wp-json/wp/v2/posts

### **Images Not Loading**

**Problem:** Flash news cards show "no image" icon

**Solution:**
1. Make sure posts have **Featured Images** set in WordPress
2. Pull down to refresh (clears image cache)
3. Check image URLs are accessible

### **"View All News" Button Not Working**

**Problem:** Button does nothing when tapped

**Solution:**
- Already works! Takes you to **News screen** (second tab)
- Or check if there's a navigation error in console

---

## 📞 **Summary**

### **Flash News Status:**
✅ **Fully Functional**  
✅ **Fetching from WordPress**  
✅ **Auto-updating**  
✅ **Images displaying**  
✅ **Ready to use!**

### **What You Need to Do:**
1. **Publish posts** on WordPress with featured images
2. **Open app** and see them appear automatically!
3. **Nothing else needed** - it's already working!

---

## 🎉 **Enjoy Your Flash News Section!**

Your app is already showing live news from your WordPress site. Just keep publishing articles on WordPress, and they'll appear automatically in the app!

**Next Steps:**
1. ✅ Publish a test article with featured image
2. ✅ Open app and pull to refresh
3. ✅ See your article in Flash News!
4. ✅ Share the app with your community!

---

**Questions? Check:**
- `WORDPRESS_INTEGRATION_README.md` - Technical details
- `QUICKSTART.md` - Quick troubleshooting
- `AUTO_SYNC_GUIDE.md` - Cache and refresh behavior
