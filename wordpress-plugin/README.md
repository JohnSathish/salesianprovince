# Salesian Province API Plugin

## 📱 Custom WordPress Plugin for Mobile App

**No third-party dependencies required!** This plugin replaces Custom Post Types UI and Advanced Custom Fields plugins.

---

## ✨ Features

- ✅ **Custom Post Types**: Birthdays and Circulars
- ✅ **REST API Integration**: Automatic API endpoints
- ✅ **Custom Meta Fields**: Birthday details and circular attachments
- ✅ **Beautiful Admin UI**: Easy-to-use interface
- ✅ **Media Uploader**: Built-in file upload
- ✅ **No Dependencies**: Completely standalone
- ✅ **Lightweight**: Single file, ~700 lines

---

## 📦 Installation

### Method 1: Upload via WordPress Admin (Recommended)

1. **Create ZIP file:**
   - Put `salesian-province-api.php` in a folder named `salesian-province-api`
   - ZIP the folder (right-click → Send to → Compressed folder)

2. **Upload to WordPress:**
   - Go to your WordPress admin panel
   - Navigate to **Plugins → Add New → Upload Plugin**
   - Click **Choose File** and select the ZIP file
   - Click **Install Now**
   - Click **Activate**

### Method 2: FTP/File Manager

1. **Upload the plugin:**
   - Connect to your server via FTP or File Manager
   - Navigate to `/wp-content/plugins/`
   - Create a new folder: `salesian-province-api`
   - Upload `salesian-province-api.php` into that folder

2. **Activate the plugin:**
   - Go to WordPress admin → **Plugins**
   - Find "Salesian Province API"
   - Click **Activate**

---

## 🚀 Quick Start

### After Activation:

1. **New menu items appear:**
   - 📱 **Mobile App** - Dashboard/help page
   - 🎂 **Birthdays** - Manage birthday wishes
   - 📢 **Circulars** - Manage notifications

2. **Add your first birthday:**
   - Go to **Birthdays → Add New**
   - Enter name as title (e.g., "Fr. John Doe")
   - Upload person's photo as Featured Image
   - Fill in Birthday Details:
     - Birthday Date: Select date
     - Designation: Fr., Br., Sr., etc.
     - Birthday Message: Custom greeting
   - Click **Publish**

3. **Add your first circular:**
   - Go to **Circulars → Add New**
   - Enter circular title
   - Write content in the editor
   - Fill in Circular Details:
     - Check "has attachment" if needed
     - Upload PDF or image
     - Enter attachment name
   - Click **Publish**

4. **Test the API:**
   - Go to **Mobile App** menu
   - Click "Test Birthdays API" button
   - You should see JSON data!

---

## 🔗 API Endpoints Created

The plugin automatically creates these REST API endpoints:

### Birthdays
```
GET https://donboscoguwahati.org/wp-json/wp/v2/birthdays
```

**Response includes:**
```json
{
  "id": 123,
  "title": {"rendered": "Fr. John Doe"},
  "acf": {
    "birthday_date": "20 January",
    "birthday_message": "Happy Birthday!",
    "designation": "Fr."
  },
  "_embedded": {
    "wp:featuredmedia": [{"source_url": "photo-url.jpg"}]
  }
}
```

### Circulars
```
GET https://donboscoguwahati.org/wp-json/wp/v2/circulars
```

**Response includes:**
```json
{
  "id": 456,
  "title": {"rendered": "Provincial Circular"},
  "content": {"rendered": "Full content..."},
  "acf": {
    "has_attachment": true,
    "attachment_type": "pdf",
    "attachment_url": "document.pdf",
    "attachment_name": "Circular.pdf"
  }
}
```

### Posts (News) - Already exists
```
GET https://donboscoguwahati.org/wp-json/wp/v2/posts
```

---

## 📋 Custom Fields Reference

### Birthday Fields
| Field | Type | Description | Example |
|-------|------|-------------|---------|
| `birthday_date` | Date | Birthday date | "20 January" |
| `designation` | Text | Title/Role | "Fr.", "Br.", "Sr." |
| `birthday_message` | Text | Greeting message | "Happy Birthday!" |

### Circular Fields
| Field | Type | Description | Example |
|-------|------|-------------|---------|
| `has_attachment` | Boolean | Has file attached | true/false |
| `attachment_type` | Text | Type of file | "pdf", "image", "link" |
| `attachment_url` | URL | File URL | "https://..." |
| `attachment_name` | Text | Display name | "Circular.pdf" |

---

## 🎨 Admin Interface

### Dashboard (Mobile App Menu)
- 📊 Content statistics
- 🔗 Quick links to add content
- 🧪 API endpoint testers
- 📚 Help documentation
- ✅ Status overview

### Birthday Edit Screen
- Title: Person's full name
- Featured Image: Person's photo (required)
- Birthday Details meta box:
  - Date picker for birthday
  - Dropdown for designation
  - Textarea for custom message
  - Helpful tips and instructions

### Circular Edit Screen
- Title: Circular title
- Content: Full circular text
- Featured Image: Optional thumbnail
- Circular Details meta box:
  - Checkbox for attachment
  - Type selector (PDF/Image/Link)
  - Media uploader button
  - URL field
  - Name field
  - Helpful tips

---

## 🔧 Technical Details

### Post Type Configuration

**Birthdays:**
- Post type slug: `birthdays`
- REST base: `birthdays`
- Supports: title, editor, thumbnail, excerpt
- Menu icon: dashicons-birthday
- Public: Yes
- REST API: Enabled

**Circulars:**
- Post type slug: `circulars`
- REST base: `circulars`
- Supports: title, editor, thumbnail, excerpt
- Menu icon: dashicons-megaphone
- Public: Yes
- REST API: Enabled

### Meta Fields Storage

All custom fields are stored as post meta with underscore prefix:
- `_birthday_date`
- `_designation`
- `_birthday_message`
- `_has_attachment`
- `_attachment_type`
- `_attachment_url`
- `_attachment_name`

### Security Features
- ✅ Nonce verification on save
- ✅ Data sanitization (text, textarea, URL)
- ✅ Capability checks
- ✅ Escaping on output
- ✅ Direct file access prevention

---

## 🎯 WordPress Compatibility

- **WordPress Version:** 5.0+
- **PHP Version:** 7.0+
- **Required:** None (completely standalone)
- **Tested up to:** WordPress 6.4
- **License:** GPL v2 or later

---

## 🐛 Troubleshooting

### API returns empty array
**Solution:**
1. Make sure content is **Published** (not draft)
2. Go to **Settings → Permalinks**
3. Click **Save Changes** (flushes rewrite rules)
4. Test API endpoint again

### Featured images not showing in API
**Solution:**
1. Make sure you set Featured Image for each post
2. Image should be uploaded to Media Library
3. Add `?_embed=true` to API URL to include media

### Custom fields not in API response
**Solution:**
1. The fields are under `acf` key in JSON
2. Make sure you filled in all fields when publishing
3. Try deactivating and reactivating the plugin

### Plugin won't activate
**Solution:**
1. Check PHP version (need 7.0+)
2. Check WordPress version (need 5.0+)
3. Check file permissions
4. View error logs in hosting panel

---

## 📞 Support

### Common Questions

**Q: Do I need Custom Post Types UI plugin?**  
A: No! This plugin replaces it.

**Q: Do I need Advanced Custom Fields (ACF)?**  
A: No! This plugin includes custom fields.

**Q: Will my existing posts be affected?**  
A: No, regular posts work as before.

**Q: Can I customize the fields?**  
A: Yes! Edit `salesian-province-api.php` and modify the meta box functions.

**Q: Is this compatible with other plugins?**  
A: Yes, it's completely standalone.

---

## 🔄 Updating the Plugin

To update the plugin with new features:

1. Deactivate the plugin
2. Replace `salesian-province-api.php` with new version
3. Reactivate the plugin
4. Your data is safe (stored in WordPress database)

---

## 📝 Changelog

### Version 1.0.0 (January 2026)
- Initial release
- Custom post types (Birthdays, Circulars)
- REST API integration
- Admin dashboard
- Meta boxes with custom fields
- Media uploader integration
- No external dependencies

---

## 🎉 Features Comparison

| Feature | This Plugin | CPT UI + ACF |
|---------|-------------|--------------|
| Custom Post Types | ✅ Built-in | ✅ Via CPT UI |
| Custom Fields | ✅ Built-in | ✅ Via ACF |
| REST API | ✅ Auto | ✅ Manual |
| Admin Dashboard | ✅ Yes | ❌ No |
| Dependencies | ✅ None | ❌ 2 plugins |
| File Size | ✅ ~700 lines | ❌ Thousands |
| Updates Needed | ✅ Rare | ❌ Frequent |
| Learning Curve | ✅ Easy | ⚠️ Moderate |

---

## 💡 Tips for Best Results

1. **Image Sizes:**
   - Birthday photos: 800x800px square
   - News featured images: 1200x630px landscape
   - Keep file sizes under 500KB

2. **Content Guidelines:**
   - Write clear, concise titles
   - Fill in all custom fields
   - Use high-quality images
   - Test API after publishing

3. **Organization:**
   - Use draft status while preparing content
   - Schedule posts for future dates
   - Use categories for news posts
   - Keep birthday dates updated

---

## 🚀 Ready to Go!

Your plugin is installed and ready. Start adding content:

1. Click **Birthdays → Add New**
2. Click **Circulars → Add New**
3. Test API endpoints
4. Open your mobile app and pull to refresh!

---

**Built with ❤️ for the Province of Mary Help of Christians, Guwahati**

For mobile app documentation, see the Flutter project README files.
