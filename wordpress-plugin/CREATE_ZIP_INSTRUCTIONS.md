# 📦 How to Create the Correct ZIP File

## ⚠️ Common Problem: "File type not allowed"

This happens when the ZIP file structure is incorrect.

---

## ✅ Correct ZIP Structure

WordPress needs this structure:

```
salesian-province-api.zip
└── salesian-province-api/         ← Folder inside ZIP
    └── salesian-province-api.php  ← Plugin file
```

**NOT this:**
```
salesian-province-api.zip
└── salesian-province-api.php  ← ❌ Wrong! No folder
```

---

## 🪟 Windows Instructions (Step by Step)

### Method 1: Using File Explorer

1. **Create a new folder:**
   - In the `wordpress-plugin` directory
   - Name it exactly: `salesian-province-api`

2. **Copy the PHP file:**
   - Copy `salesian-province-api.php`
   - Paste it INSIDE the `salesian-province-api` folder
   - You should now have: `salesian-province-api/salesian-province-api.php`

3. **Create ZIP:**
   - Right-click the `salesian-province-api` FOLDER (not the PHP file)
   - Select **Send to → Compressed (zipped) folder**
   - Windows will create `salesian-province-api.zip`

4. **Verify:**
   - Double-click the ZIP file to open it
   - You should see a folder first, then the PHP file inside
   - Structure: `ZIP → folder → .php file` ✅

5. **Upload to WordPress:**
   - Now upload this ZIP file
   - It should work! ✅

### Method 2: Using 7-Zip or WinRAR

If you have 7-Zip or WinRAR installed:

1. **Create folder structure:**
   ```
   salesian-province-api/
   └── salesian-province-api.php
   ```

2. **Right-click the FOLDER:**
   - Choose **7-Zip → Add to archive** (or WinRAR equivalent)
   - Archive format: ZIP
   - Archive name: `salesian-province-api.zip`
   - Click OK

3. **Upload to WordPress**

---

## 🍎 macOS Instructions

1. **Create folder:**
   ```bash
   mkdir salesian-province-api
   ```

2. **Copy file:**
   ```bash
   cp salesian-province-api.php salesian-province-api/
   ```

3. **Create ZIP:**
   ```bash
   zip -r salesian-province-api.zip salesian-province-api/
   ```

4. **Upload to WordPress**

---

## 🐧 Linux Instructions

```bash
# Create folder
mkdir salesian-province-api

# Copy file
cp salesian-province-api.php salesian-province-api/

# Create ZIP with correct structure
zip -r salesian-province-api.zip salesian-province-api/

# Upload to WordPress
```

---

## ✅ Quick Test: Is My ZIP Correct?

**Open the ZIP file and check:**

✅ **Correct structure:**
```
salesian-province-api.zip
├── salesian-province-api/          ← You see a FOLDER first
    └── salesian-province-api.php   ← Then the PHP file
```

❌ **Wrong structure:**
```
salesian-province-api.zip
└── salesian-province-api.php       ← PHP file directly (no folder)
```

If you see the PHP file directly when you open the ZIP, it's wrong!

---

## 🔄 Alternative: Use FTP Instead

If you still get errors, skip ZIP upload and use FTP:

### Using FTP/cPanel:

1. **Log into your hosting:**
   - Use FileZilla, cPanel File Manager, or similar

2. **Navigate to:**
   ```
   /public_html/wp-content/plugins/
   ```
   (or `/www/` or `/httpdocs/` depending on your host)

3. **Create new folder:**
   - Name: `salesian-province-api`

4. **Upload the PHP file:**
   - Upload `salesian-province-api.php` into that folder
   - Final path: `/wp-content/plugins/salesian-province-api/salesian-province-api.php`

5. **Activate in WordPress:**
   - Go to WordPress Admin → Plugins
   - Find "Salesian Province API"
   - Click Activate

**This always works!** No ZIP needed.

---

## 🛡️ Security Note

**Why does WordPress block it?**

WordPress blocks direct PHP uploads for security. The correct folder structure inside a ZIP is safe because WordPress can verify it's a proper plugin structure.

---

## 📝 Checklist Before Upload

- [ ] Created folder named `salesian-province-api`
- [ ] Copied PHP file INSIDE the folder
- [ ] Right-clicked the FOLDER (not the file)
- [ ] Created ZIP of the folder
- [ ] Opened ZIP to verify folder → file structure
- [ ] Ready to upload!

---

## 🎯 Still Getting Errors?

### Error: "The uploaded file exceeds the upload_max_filesize directive in php.ini"

**Solution:** Use FTP method instead (file is only 30KB, so this is rare)

### Error: "Could not create directory"

**Solution:** 
1. Check folder permissions on server
2. Or use FTP method

### Error: "Plugin install failed"

**Solution:**
1. Use FTP method (most reliable)
2. Or ask your hosting support to upload it

---

## ✨ Recommended: FTP Method

**Most reliable for first-time users:**

1. Download FileZilla (free): https://filezilla-project.org/
2. Get FTP credentials from your hosting panel
3. Connect to your site
4. Upload directly to `/wp-content/plugins/`
5. Activate in WordPress

**No ZIP needed. Always works.** ✅

---

## 💡 Pro Tip

Once you have the correct ZIP structure, save it for future use. You can update the PHP file inside the ZIP anytime without recreating the structure.

---

**Need help?** Use the FTP method - it's actually easier! 🚀
