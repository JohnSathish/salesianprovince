# WordPress Integration Setup Guide

## 📋 Overview

This guide will help you configure your WordPress site (https://donboscoguwahati.org/) to work seamlessly with your Flutter mobile app. The app will fetch **news articles, birthday wishes, and notifications** from your WordPress site.

---

## 🎯 Two Setup Options

### Option 1: Custom Plugin (RECOMMENDED) ⭐
**Installation time: 3 minutes**

Use our custom-built plugin - no third-party dependencies!
- ✅ Lightweight single-file plugin
- ✅ No external dependencies
- ✅ Beautiful admin interface
- ✅ REST API ready out of the box

**See:** `wordpress-plugin/INSTALLATION.md` for quick setup

### Option 2: Third-Party Plugins
**Installation time: 30 minutes**

Use existing plugins if you prefer:
- Custom Post Types UI
- Advanced Custom Fields (ACF)

This guide covers **both options** below.

---

## ✅ Prerequisites

### For Custom Plugin (Option 1):
- WordPress 5.0+ (REST API is built-in)
- Admin access to WordPress dashboard
- PHP 7.0+
- That's it! ✅

### For Third-Party Plugins (Option 2):
- WordPress 5.0+ (REST API is built-in)
- Admin access to WordPress dashboard
- **Custom Post Types UI** plugin
- Advanced Custom Fields (ACF) plugin

---

## 🔧 Step 1: Choose Your Setup Method

### OPTION 1: Install Custom Plugin (RECOMMENDED) ⭐

**Quick 3-minute setup!**

1. **Get the plugin:**
   - Go to `wordpress-plugin` folder in your project
   - Follow `INSTALLATION.md` instructions

2. **Install:**
   - Upload via WordPress admin (easiest)
   - OR upload via FTP/cPanel

3. **Done!**
   - Custom post types automatically created ✅
   - REST API automatically enabled ✅
   - Admin interface ready ✅
   - Skip to Step 4 (Adding Content)

**With the custom plugin, you can SKIP Steps 2 and 3!** 🎉

---

### OPTION 2: Use Third-Party Plugins

If you prefer using existing plugins:

#### 1. Custom Post Types UI (Already Installed ✅)
This plugin allows you to create custom post types for birthdays and circulars.

#### 2. Advanced Custom Fields (ACF) - Recommended
Install from WordPress Admin:
1. Go to **Plugins → Add New**
2. Search for "Advanced Custom Fields"
3. Install and activate

**Continue to Steps 2 and 3 below...**

---

## 📝 Step 2: Create Custom Post Types (SKIP if using Custom Plugin)

> **Note:** If you installed the custom plugin (Option 1), **SKIP this step!** 
> Post types are automatically created. Jump to Step 4.

### For Third-Party Plugins (Option 2 only):

### A. Birthday Wishes Custom Post Type

Go to **CPT UI → Add/Edit Post Types** and create:

```
Post Type Slug: birthdays
Plural Label: Birthdays
Singular Label: Birthday

Settings:
✅ Has Archive
✅ Show in REST API (IMPORTANT!)
REST API Base Slug: birthdays

Supports:
✅ Title
✅ Editor
✅ Featured Image
✅ Excerpt
✅ Custom Fields
```

### B. Circulars/Notifications Custom Post Type

Go to **CPT UI → Add/Edit Post Types** and create:

```
Post Type Slug: circulars
Plural Label: Circulars
Singular Label: Circular

Settings:
✅ Has Archive
✅ Show in REST API (IMPORTANT!)
REST API Base Slug: circulars

Supports:
✅ Title
✅ Editor
✅ Featured Image
✅ Excerpt
✅ Custom Fields
```

---

## 🎨 Step 3: Add Custom Fields (SKIP if using Custom Plugin)

> **Note:** If you installed the custom plugin (Option 1), **SKIP this step!** 
> Custom fields are built-in. Jump to Step 4.

### For ACF Plugin (Option 2 only):

### For Birthdays:

Go to **Custom Fields → Add New**

**Field Group Name:** Birthday Details

**Location Rules:** Show this field group if "Post Type is equal to birthdays"

**Add Fields:**

1. **Birthday Date**
   - Field Type: Date Picker
   - Field Name: `birthday_date`
   - Display Format: `d F` (e.g., "20 January")
   - Return Format: `d F`

2. **Birthday Message** (Optional)
   - Field Type: Text
   - Field Name: `birthday_message`
   - Default: "Wishing you a blessed birthday filled with God's grace"

3. **Designation**
   - Field Type: Text
   - Field Name: `designation`
   - Placeholder: e.g., "Fr.", "Br.", "Sr."

### For Circulars/Notifications:

**Field Group Name:** Circular Details

**Location Rules:** Show this field group if "Post Type is equal to circulars"

**Add Fields:**

1. **Has Attachment**
   - Field Type: True/False
   - Field Name: `has_attachment`

2. **Attachment Type**
   - Field Type: Select
   - Field Name: `attachment_type`
   - Choices: 
     - pdf : PDF Document
     - image : Image
     - link : External Link

3. **Attachment URL**
   - Field Type: File/URL
   - Field Name: `attachment_url`

4. **Attachment Name**
   - Field Type: Text
   - Field Name: `attachment_name`

---

## 📊 Step 4: Adding Content (WORKS FOR BOTH OPTIONS)

This step is the same whether you use the custom plugin or third-party plugins!

### Adding Birthday Wishes

1. Go to **Birthdays → Add New**
2. **Title:** Full name (e.g., "Fr. John D'Souza")
3. **Featured Image:** Upload photo of the person
4. **Birthday Date:** Select date (e.g., "20 January")
5. **Birthday Message:** (Optional) Custom message
6. **Designation:** Fr., Br., or Sr.
7. Click **Publish**

### Adding Circulars/Notifications

1. Go to **Circulars → Add New**
2. **Title:** Circular title (e.g., "Provincial Circular - January 2026")
3. **Content:** Full content of the circular
4. **Featured Image:** (Optional) Thumbnail image
5. **Has Attachment:** Yes/No
6. If yes:
   - Select attachment type (PDF, Image, Link)
   - Upload file or enter URL
   - Enter attachment name
7. Click **Publish**

### Using Regular Posts for News

Your existing news posts will automatically work! Just make sure:
- Posts have **Featured Images**
- Posts are **Published** (not draft)
- Categories are properly assigned

---

## 🔍 Step 5: Verify REST API Endpoints

Test if your endpoints are working by visiting these URLs in your browser:

### Test Posts (News):
```
https://donboscoguwahati.org/wp-json/wp/v2/posts
```

### Test Birthdays:
```
https://donboscoguwahati.org/wp-json/wp/v2/birthdays
```

### Test Circulars:
```
https://donboscoguwahati.org/wp-json/wp/v2/circulars
```

You should see JSON data. If you get an error, make sure:
- The post type has "Show in REST API" enabled
- Permalinks are set to "Post name" (Settings → Permalinks)

---

## 🎯 Step 6: Testing the Mobile App

Once WordPress is configured:

1. Open your Flutter app
2. The app will automatically fetch:
   - **News** from `/wp-json/wp/v2/posts`
   - **Birthdays** from `/wp-json/wp/v2/birthdays`
   - **Circulars** from `/wp-json/wp/v2/circulars`

### Expected Behavior:

- **Home Screen:** Shows latest 4 news articles in "Flash News" section
- **Birthday Wishes:** Shows upcoming/today's birthdays with photos
- **News Screen:** Shows all news with search, filtering, pagination
- **Notifications:** Shows circulars/announcements with attachments

---

## 🐛 Troubleshooting

### No Data Showing in App?

1. **Check REST API is accessible:**
   ```
   https://donboscoguwahati.org/wp-json/wp/v2/
   ```
   Should show available endpoints

2. **Check Custom Post Types have REST enabled:**
   - Go to CPT UI
   - Edit each post type
   - Ensure "Show in REST API" is checked

3. **Check you have published content:**
   - Birthdays should have status = "Published"
   - Featured images should be uploaded
   - ACF fields should be filled

4. **Clear app cache:**
   - Force stop the app
   - Restart it

### Images Not Loading?

- Make sure Featured Images are set for posts
- Check image URLs are accessible (not behind auth)
- Try opening image URL directly in browser

### Birthdays Not Showing?

- Verify ACF fields are saved
- Check birthday date format is correct
- Ensure featured image is uploaded for each birthday

---

## 📱 App Features

### What the App Does:

1. **Auto-refresh:** Pull down to refresh any screen
2. **Offline Support:** Cached images work offline
3. **Search:** Search news and notifications
4. **Categories:** Filter news by category
5. **Birthday Animations:** Tap birthday cards for confetti!

---

## 🔐 Security Notes

- REST API is **publicly accessible** (as requested)
- No authentication required
- WordPress admin area remains secure with your login
- Only published content is visible via API

---

## 🎉 Sample Data Structure

### Example Birthday Entry:
```
Title: Fr. Kolombiya Rabha
Featured Image: photo-of-fr-kolombiya.jpg
Birthday Date: 19 January
Birthday Message: God Bless you
Designation: Fr.
```

### Example Circular Entry:
```
Title: Provincial Circular - January 2026
Content: Dear Confreres, Greetings from...
Featured Image: circular-thumbnail.jpg
Has Attachment: Yes
Attachment Type: pdf
Attachment URL: https://donboscoguwahati.org/wp-content/uploads/.../circular.pdf
Attachment Name: Provincial_Circular_Jan_2026.pdf
```

---

## 📞 Need Help?

If you encounter issues:

1. Check WordPress error logs (Hosting → Error Logs)
2. Verify plugin versions are up to date
3. Test REST API endpoints in browser first
4. Check Flutter app debug console for error messages

---

## ✨ Future Enhancements

Consider adding:
- Push notifications when new circulars are published
- User authentication for restricted content
- Events custom post type
- Photo galleries custom post type
- Comments/reactions on posts

---

**Happy Publishing! 🚀**

For technical support with the mobile app, check the app's debug console or logs.
