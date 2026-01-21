# WordPress Push Notifications - Step-by-Step Setup

## 🎯 What We're Setting Up

When you publish a Birthday, News, or Circular in WordPress, the app will automatically send push notifications to all users' phones.

---

## 📋 Before We Start - Quick Check

Make sure you have:
- ✅ WordPress admin access
- ✅ FTP/cPanel access (or File Manager plugin)
- ✅ Firebase Console access
- ✅ App installed on at least one phone (for testing)

---

## 🚀 STEP 1: Get Firebase Service Account Key

### **1.1 Go to Firebase Console**

Open this link in your browser:
```
https://console.firebase.google.com/project/salesian-province-app-ing/settings/serviceaccounts/adminsdk
```

Or manually:
1. Go to https://console.firebase.google.com
2. Click on "salesian-province-app-ing" project
3. Click ⚙️ (gear icon) → Project settings
4. Click "Service accounts" tab

### **1.2 Generate the Key**

You should see a page that says "Firebase Admin SDK"

1. Look for the button that says **"Generate new private key"**
2. Click it
3. A dialog will appear saying "Generate new private key"
4. Click **"Generate key"** button
5. A JSON file will download automatically (name like `salesian-province-app-ing-firebase-adminsdk-xxxxx.json`)

### **1.3 Rename the File**

1. Find the downloaded file (usually in Downloads folder)
2. Rename it to: **`firebase-service-account.json`** (exact name!)

✅ **Checkpoint:** You should have a file called `firebase-service-account.json` ready to upload.

---

## 🚀 STEP 2: Upload to WordPress Server

You need to upload the JSON file to a specific location in WordPress.

### **Method A: Using cPanel File Manager** (Recommended)

1. **Login to cPanel:**
   - Go to your hosting cPanel (ask your hosting provider for URL)
   - Login with your credentials

2. **Open File Manager:**
   - Find and click "File Manager" icon
   - Navigate to your WordPress root folder (usually `public_html` or `www`)

3. **Navigate to wp-content/uploads:**
   - Click on `wp-content` folder
   - Click on `uploads` folder

4. **Upload the File:**
   - Click "Upload" button at the top
   - Choose your `firebase-service-account.json` file
   - Wait for upload to complete (it's small, should be quick)

5. **Verify File Location:**
   The file should now be at:
   ```
   /wp-content/uploads/firebase-service-account.json
   ```

### **Method B: Using FTP** (Alternative)

1. **Connect via FTP:**
   - Use FileZilla or any FTP client
   - Connect to your server

2. **Navigate to:**
   ```
   /wp-content/uploads/
   ```

3. **Upload:**
   - Drag `firebase-service-account.json` into this folder

### **Method C: Using WordPress File Manager Plugin** (If you have one)

1. Install "File Manager" plugin from WordPress
2. Go to File Manager in WordPress admin
3. Navigate to `wp-content/uploads/`
4. Upload `firebase-service-account.json`

✅ **Checkpoint:** The file `firebase-service-account.json` is now in `/wp-content/uploads/` folder.

---

## 🚀 STEP 3: Update WordPress Plugin

### **3.1 Download the Push Notification Code**

The file is already created at:
```
c:\salesianprovince\wordpress-plugin\push-notifications-integration.php
```

### **3.2 Two Options to Add This Code:**

#### **Option A: Add to Existing Plugin File** (Easier)

1. **Open your plugin file:**
   - Via cPanel File Manager or FTP
   - Navigate to: `/wp-content/plugins/salesian-province-api/salesian-province-api.php`
   - Right-click → Edit

2. **Scroll to the very bottom** of the file

3. **Copy the entire content** of `push-notifications-integration.php`

4. **Paste at the bottom** of `salesian-province-api.php` (after all existing code)

5. **Save the file**

#### **Option B: Create New File and Include** (Cleaner)

1. **Upload the file:**
   - Upload `push-notifications-integration.php` to `/wp-content/plugins/salesian-province-api/`

2. **Edit main plugin file:**
   - Open `salesian-province-api.php`
   - Add this line at the bottom:
   ```php
   // Include push notifications
   require_once plugin_dir_path(__FILE__) . 'push-notifications-integration.php';
   ```
   - Save

### **3.3 Reactivate Plugin**

1. **Go to WordPress Admin:**
   - Navigate to: Plugins → Installed Plugins

2. **Find "Salesian Province API"**

3. **Deactivate it:**
   - Click "Deactivate" link

4. **Activate it again:**
   - Click "Activate" link

✅ **Checkpoint:** Plugin is reactivated with push notification code.

---

## 🚀 STEP 4: Verify Configuration

### **4.1 Check Admin Dashboard**

1. **Go to WordPress Dashboard** (admin home page)

2. **Look for a notice at the top:**
   - ✅ GREEN: "Firebase service account configured" → You're good!
   - ⚠️ YELLOW: "Firebase service account not configured" → File not in right place

### **4.2 Check Configuration Page**

1. **Go to:** Settings → Test Notifications

2. **You should see:**
   ```
   Configuration Status
   ✅ Firebase service account configured
   Project ID: salesian-province-app-ing
   Client Email: firebase-adminsdk-xxxxx@...
   ```

3. **If you see errors:**
   - Check file location: `/wp-content/uploads/firebase-service-account.json`
   - Check file name (exact spelling matters!)
   - Check file permissions (should be 644)

✅ **Checkpoint:** Configuration page shows green checkmarks.

---

## 🚀 STEP 5: Test Notification

### **5.1 Send Test Notification**

1. **Still on Settings → Test Notifications page**

2. **Fill in the form:**
   - **Topic:** Select `all_users`
   - **Title:** `Test from WordPress`
   - **Message:** `If you see this, notifications are working!`

3. **Click:** "Send Test Notification" button

4. **You should see:**
   - ✅ "Test notification sent successfully!"
   - OR
   - ❌ "Failed to send test notification. Check error logs."

### **5.2 Check Your Phone**

Within 5-10 seconds, you should receive a notification on your phone!

**If you don't see it:**
- Is the app installed?
- Did you open the app at least once? (This subscribes you to topics)
- Check notification settings on your phone

### **5.3 Check Firebase Console**

1. **Go to:**
   ```
   https://console.firebase.google.com/project/salesian-province-app-ing/messaging
   ```

2. **Look at recent campaigns:**
   - Should show notifications sent
   - Check "Sends" and "Impressions" numbers

✅ **Checkpoint:** You received the test notification on your phone!

---

## 🚀 STEP 6: Test Real Notification

### **Test with Birthday:**

1. **Go to:** Birthdays → Add New

2. **Fill in:**
   - Name: `Test Person`
   - Birthday Date: `25-01-2026`
   - Upload a photo (Featured Image)

3. **Click:** "Publish" button

4. **Check your phone:**
   - Should receive: "🎉 Birthday Wishes - Wishing Test Person a blessed birthday!"

### **Test with News:**

1. **Go to:** Posts → Add New

2. **Fill in:**
   - Title: `Test News Article`
   - Content: Some text
   - Featured Image (optional)

3. **Click:** "Publish" button

4. **Check your phone:**
   - Should receive: "📰 New Article Published - Test News Article"

### **Test with Circular:**

1. **Go to:** Circulars → Add New

2. **Fill in:**
   - Title: `Test Circular`
   - Content: Some text

3. **Click:** "Publish" button

4. **Check your phone:**
   - Should receive: "📢 New Circular - Test Circular"

✅ **Checkpoint:** All three notification types work!

---

## 🎉 DONE!

Once all tests pass, your WordPress is fully integrated with push notifications!

### **What Happens Now:**

Every time you publish:
- ✅ **Birthday** → Notification sent to `birthdays` and `all_users` topics
- ✅ **News** → Notification sent to `news` and `all_users` topics
- ✅ **Circular** → Notification sent to `all_users` topic

---

## 🐛 TROUBLESHOOTING

### **Problem 1: "Failed to get FCM access token"**

**Check:**
1. Is `firebase-service-account.json` valid JSON?
   - Open it in a text editor
   - Should look like proper JSON (curly braces, quotes, etc.)
2. Does it contain `private_key` and `client_email`?
3. Did you download from the correct Firebase project?

**Fix:**
- Re-download the service account JSON from Firebase
- Replace the old file

---

### **Problem 2: "Firebase service account not configured"**

**Check File Location:**
```
/wp-content/uploads/firebase-service-account.json
```

**Common mistakes:**
- ❌ File in wrong folder (like `/wp-content/plugins/`)
- ❌ Wrong filename (like `firebase-adminsdk-xxxxx.json`)
- ❌ File permissions wrong

**Fix:**
1. Move file to exact location
2. Rename to exact name
3. Set permissions to 644:
   - In cPanel File Manager: Right-click → Change Permissions → 644

---

### **Problem 3: Notification sent but not received**

**Check Phone:**
1. Is app installed? (76.8 MB version)
2. Did you open it at least once?
3. Are notifications enabled in phone settings?

**Check App:**
1. Open the app
2. Wait 30 seconds (to subscribe to topics)
3. Try sending test notification again

**Check Firebase Console:**
```
https://console.firebase.google.com/project/salesian-province-app-ing/messaging
```
- Look at "Sends" count
- If 0, no devices are subscribed
- If >0, notifications are being sent

---

### **Problem 4: Works once, then stops**

**Cause:** Duplicate prevention

**Check:**
- Each post can only trigger one notification
- It's marked with `_notification_sent` metadata

**To reset:**
1. Go to WordPress admin
2. Navigate to the post
3. Delete it and create a new one
4. OR use this SQL in phpMyAdmin:
```sql
DELETE FROM wp_postmeta WHERE meta_key = '_notification_sent';
```

---

## 📞 NEED HELP?

### **Diagnostic Steps:**

1. **Enable WordPress Debug:**
   Edit `wp-config.php`:
   ```php
   define('WP_DEBUG', true);
   define('WP_DEBUG_LOG', true);
   ```

2. **Check Error Log:**
   - Look at: `/wp-content/debug.log`
   - Search for: "FCM" or "Firebase" or "notification"

3. **Check Server Requirements:**
   - PHP 7.4+
   - OpenSSL enabled
   - `wp_remote_post` function available

4. **Test Service Account:**
   - Open Settings → Test Notifications
   - Check Configuration Status section
   - If red ❌, fix the service account file first

---

## ✅ SUCCESS INDICATORS

You'll know everything is working when:

1. ✅ WordPress shows "Firebase service account configured"
2. ✅ Test notification from admin page works
3. ✅ Publishing a birthday sends notification
4. ✅ Publishing news sends notification
5. ✅ Firebase Console shows increasing "Sends" count
6. ✅ Your phone receives notifications within 5-10 seconds

---

## 📝 QUICK REFERENCE

**File Locations:**
```
Service Account: /wp-content/uploads/firebase-service-account.json
Plugin Code: /wp-content/plugins/salesian-province-api/salesian-province-api.php
Debug Log: /wp-content/debug.log
```

**Admin Pages:**
```
Test Notifications: Settings → Test Notifications
Firebase Console: https://console.firebase.google.com/project/salesian-province-app-ing
```

**Topics:**
```
all_users   → Everyone
birthdays   → Birthday notifications only
news        → News notifications only
```

---

**Ready to start? Begin with Step 1!** 🚀
