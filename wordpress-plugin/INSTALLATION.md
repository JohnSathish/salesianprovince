# 🚀 Quick Installation Guide

## Salesian Province API Plugin

**Installation time: 2 minutes**

---

## ⚠️ Getting "File Type Not Allowed" Error?

**See:** `CREATE_ZIP_INSTRUCTIONS.md` for detailed solutions!

**Quick fix:** Use FTP method below instead (easiest and most reliable!)

---

## Step 1: Choose Installation Method

### 🌟 RECOMMENDED: FTP/cPanel Method (Easiest!)

**No ZIP needed. Always works. Takes 2 minutes.**

Skip to Step 2B below.

### Alternative: ZIP Upload Method

**Need correct folder structure!** See `CREATE_ZIP_INSTRUCTIONS.md`

1. Create folder named `salesian-province-api`
2. Put `salesian-province-api.php` INSIDE that folder
3. ZIP the FOLDER (not the file)
4. Verify: Open ZIP, should see folder first, then PHP file
5. Continue to Step 2A below

---

## Step 2: Install in WordPress

### Option A: Upload via WordPress Admin (Easiest)

1. **Log into WordPress:**
   - Go to https://donboscoguwahati.org/wp-admin/
   - Enter your credentials

2. **Upload plugin:**
   - Click **Plugins** in left sidebar
   - Click **Add New** at the top
   - Click **Upload Plugin** button
   - Click **Choose File**
   - Select your `salesian-province-api.zip` file
   - Click **Install Now**
   - Wait for upload (5-10 seconds)

3. **Activate:**
   - Click **Activate Plugin**
   - Done! ✅

### Option B: Upload via FTP/cPanel (RECOMMENDED - No ZIP errors!) 🌟

1. **Connect to your server:**
   - Use FileZilla, cPanel File Manager, or your hosting's file manager

2. **Navigate to plugins folder:**
   ```
   /wp-content/plugins/
   ```

3. **Create folder:**
   - Create new folder: `salesian-province-api`

4. **Upload file:**
   - Upload `salesian-province-api.php` into the folder
   - Path should be: `/wp-content/plugins/salesian-province-api/salesian-province-api.php`

5. **Activate in WordPress:**
   - Go to WordPress admin → **Plugins**
   - Find "Salesian Province API"
   - Click **Activate**
   - Done! ✅

---

## Step 3: Verify Installation (30 seconds)

After activation, you should see:

✅ New menu items in WordPress admin:
- 📱 **Mobile App** (near top of sidebar)
- 🎂 **Birthdays**
- 📢 **Circulars**

✅ Click **Mobile App** to see the dashboard with:
- Quick start guide
- Content statistics
- API test buttons

---

## Step 4: Test It! (1 minute)

### Add a Test Birthday:

1. Click **Birthdays → Add New**
2. Title: `Fr. Test User`
3. Click **Set featured image** (right sidebar)
4. Upload any photo
5. In **Birthday Details**:
   - Birthday Date: Today's date
   - Designation: Fr.
   - Message: "Test message"
6. Click **Publish**

### Test the API:

1. Click **Mobile App** in sidebar
2. Click **Test Birthdays API** button
3. You should see JSON data! ✅

Example:
```json
[
  {
    "id": 123,
    "title": {"rendered": "Fr. Test User"},
    "acf": {
      "birthday_date": "21 January",
      "designation": "Fr.",
      "birthday_message": "Test message"
    }
  }
]
```

---

## Step 5: Use in Mobile App (Instant!)

Your Flutter app will now fetch birthdays automatically!

1. Open the Flutter app
2. Pull down to refresh home screen
3. Birthday will appear in Birthday Wishes section! 🎂

---

## 🎉 That's It!

You're all set! No third-party plugins needed.

---

## Next Steps

### Add Real Content:

1. **Add more birthdays:**
   - Go to **Birthdays → Add New**
   - Add priests, brothers, sisters
   - Use real photos and dates

2. **Add circulars:**
   - Go to **Circulars → Add New**
   - Add provincial circulars
   - Attach PDFs if needed

3. **Continue with news:**
   - Use **Posts** as usual
   - Add featured images
   - App fetches automatically

### Test Everything:

- Test birthdays API: `https://donboscoguwahati.org/wp-json/wp/v2/birthdays`
- Test circulars API: `https://donboscoguwahati.org/wp-json/wp/v2/circulars`
- Test posts API: `https://donboscoguwahati.org/wp-json/wp/v2/posts`

---

## 🐛 Troubleshooting

### ⚠️ "File type not allowed" error when uploading ZIP
**This is the most common issue!**

**Solution 1 (Easiest):** Use FTP method instead (Step 2B above)

**Solution 2:** Create correct ZIP structure:
- See `CREATE_ZIP_INSTRUCTIONS.md` for detailed guide
- ZIP must contain folder, not just PHP file
- Structure: `ZIP → folder → PHP file`

**Solution 3:** Ask your hosting support to upload it for you

### Plugin won't activate
- Check PHP version (need 7.0+)
- Check file permissions (should be 644)
- Try uploading again via FTP

### API returns 404
1. Go to **Settings → Permalinks**
2. Click **Save Changes** (don't change anything)
3. This refreshes the rewrite rules
4. Try API again

### Menu items don't appear
- Make sure plugin is **activated**
- Try logging out and back in
- Clear browser cache

### API returns empty array
- Make sure content is **Published** (not draft)
- Add `?_embed=true` to URL to see more data
- Check that you added a featured image

### ZIP structure is confusing
- Just use FTP method instead! Much simpler
- No ZIP needed with FTP
- See `CREATE_ZIP_INSTRUCTIONS.md` if you must use ZIP

---

## 📞 Need Help?

1. Check the **Mobile App** dashboard for help
2. See `README.md` for detailed documentation
3. Test API endpoints in browser first
4. Check WordPress error logs in hosting panel

---

## ✨ What You Get

✅ **No third-party plugins needed**  
✅ **Lightweight and fast**  
✅ **Beautiful admin interface**  
✅ **REST API ready**  
✅ **Mobile app compatible**  
✅ **Easy to use**  

---

## 📊 Quick Reference

| Task | Location |
|------|----------|
| Add Birthday | Birthdays → Add New |
| Add Circular | Circulars → Add New |
| Add News | Posts → Add New |
| View Dashboard | Mobile App menu |
| Test API | Mobile App → Test buttons |
| Settings | Settings → Permalinks |

---

**Installation complete! 🎉**

Your WordPress is now powering your mobile app!

---

**Time to complete:**
- Installation: 2 minutes
- First test birthday: 1 minute
- Total: 3 minutes

**No complexity. No dependencies. Just works.** ✅
