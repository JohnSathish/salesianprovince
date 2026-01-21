# WordPress Push Notifications Setup Guide

## 🎯 **Objective**
Enable automatic push notifications from WordPress when Birthdays, News, or Circulars are published.

---

## 📋 **Prerequisites**

✅ WordPress plugin (salesian-province-api.php) installed  
✅ Firebase project configured  
✅ Flutter app installed on devices  
✅ Devices have subscribed to topics (all_users, birthdays, news)

---

## 🔧 **Setup Steps**

### **Step 1: Get Firebase Service Account JSON**

1. **Go to Firebase Console:**
   ```
   https://console.firebase.google.com/project/salesian-province-app-ing/settings/serviceaccounts/adminsdk
   ```

2. **Generate New Private Key:**
   - Click on "Generate new private key"
   - Click "Generate key" in the dialog
   - A JSON file will download automatically

3. **Rename the file:**
   ```
   firebase-service-account.json
   ```

4. **Save it for next step**

---

### **Step 2: Upload Service Account to WordPress**

**Option A: Via FTP/cPanel File Manager:**

1. Connect to your WordPress hosting
2. Navigate to:
   ```
   /wp-content/uploads/
   ```

3. Upload `firebase-service-account.json` here
4. Set file permissions to `644`

**Option B: Via WordPress Admin (requires plugin):**

1. Install "File Manager" plugin (if you have one)
2. Navigate to `wp-content/uploads/`
3. Upload the JSON file

**⚠️ IMPORTANT:** The file MUST be at this exact location:
```
/wp-content/uploads/firebase-service-account.json
```

---

### **Step 3: Update WordPress Plugin**

1. **Open your WordPress plugin file:**
   ```
   wp-content/plugins/salesian-province-api/salesian-province-api.php
   ```

2. **Add the push notification code:**
   - Copy the entire contents of `push-notifications-integration.php`
   - Paste at the END of your `salesian-province-api.php` file
   - **OR** include it:
   ```php
   // At the end of salesian-province-api.php, add:
   require_once plugin_dir_path(__FILE__) . 'push-notifications-integration.php';
   ```

3. **Save the file**

4. **Reactivate the plugin** in WordPress admin:
   - Go to Plugins → Installed Plugins
   - Deactivate "Salesian Province API"
   - Activate it again

---

### **Step 4: Verify Configuration**

1. **Check Admin Notice:**
   - Go to WordPress Dashboard
   - Look for a green success notice about Firebase configuration
   - If you see a warning, the service account file is not in the right place

2. **Check Configuration Page:**
   - Go to: Settings → Test Notifications
   - You should see:
     ```
     ✅ Firebase service account configured
     Project ID: salesian-province-app-ing
     Client Email: firebase-adminsdk-xxxxx@salesian-province-app-ing.iam.gserviceaccount.com
     ```

---

### **Step 5: Test Notifications**

#### **Method 1: Test Page (Recommended)**

1. Go to: **Settings → Test Notifications**
2. Fill in the form:
   - **Topic:** `all_users`
   - **Title:** `Test from WordPress`
   - **Message:** `This is a test notification`
3. Click "Send Test Notification"
4. Check your phone - notification should appear within 5-10 seconds

#### **Method 2: Publish Content**

1. **Test Birthday Notification:**
   - Go to: Birthdays → Add New
   - Enter name and birthday date
   - Set Featured Image
   - Click "Publish"
   - Notification should be sent to `birthdays` and `all_users` topics

2. **Test News Notification:**
   - Go to: Posts → Add New
   - Write a title and content
   - Click "Publish"
   - Notification should be sent to `news` and `all_users` topics

3. **Test Circular Notification:**
   - Go to: Circulars → Add New
   - Enter title and content
   - Click "Publish"
   - Notification should be sent to `all_users` topic

---

## 🐛 **Troubleshooting**

### **Problem 1: "Firebase service account not configured" warning**

**Solution:**
- Check file location: `/wp-content/uploads/firebase-service-account.json`
- Check file permissions: Should be `644`
- Check file content: Must be valid JSON

### **Problem 2: Notifications not received on phone**

**Checklist:**
1. **Is the app installed and opened at least once?**
   - App must be opened to subscribe to topics

2. **Check Firebase Console:**
   ```
   https://console.firebase.google.com/project/salesian-province-app-ing/messaging
   ```
   - Check if notifications are being sent
   - Look at "Sent" count

3. **Check WordPress error log:**
   - Enable WP_DEBUG in wp-config.php:
   ```php
   define('WP_DEBUG', true);
   define('WP_DEBUG_LOG', true);
   ```
   - Check `/wp-content/debug.log` for errors

4. **Test with Firebase Console directly:**
   - Send a test notification from Firebase
   - If that works, the issue is with WordPress integration

### **Problem 3: "Failed to get FCM access token"**

**Solution:**
- Check that `firebase-service-account.json` is valid
- Check that it contains `private_key` and `client_email`
- Ensure OpenSSL is enabled on your server

### **Problem 4: Notifications sent multiple times**

**Solution:**
- The plugin prevents duplicates using post meta
- If you see duplicates, clear post meta:
```sql
DELETE FROM wp_postmeta WHERE meta_key = '_notification_sent';
```

---

## 📊 **How It Works**

### **Notification Flow:**

```
WordPress Publishes Post
         ↓
Plugin Hook Triggered (publish_birthdays, publish_post, etc.)
         ↓
Check if notification already sent (_notification_sent meta)
         ↓
Generate notification title & body
         ↓
Get Firebase access token (using service account)
         ↓
Send to FCM V1 API
         ↓
FCM delivers to topic subscribers
         ↓
App receives notification
         ↓
Mark as sent (to prevent duplicates)
```

### **Topics:**

| Topic | Subscribers | Triggered By |
|-------|------------|--------------|
| `all_users` | All app users | Birthdays, News, Circulars |
| `birthdays` | Users interested in birthdays | Birthday posts only |
| `news` | Users interested in news | News posts only |

---

## 🔒 **Security Notes**

1. **Service Account File:**
   - Contains private key - keep secure!
   - Never commit to version control
   - File permissions should be `644` (readable only by owner)

2. **Access Token:**
   - Generated on-demand
   - Expires after 1 hour
   - Never stored or logged

3. **WordPress:**
   - Only admin users can access test notification page
   - Notifications are only sent when posts are published
   - Duplicate notifications are prevented

---

## 📝 **Maintenance**

### **To Disable Notifications:**

1. Remove or comment out the hooks in `push-notifications-integration.php`:
```php
// add_action('publish_birthdays', 'sp_send_birthday_notification', 10, 2);
// add_action('publish_post', 'sp_send_news_notification', 10, 2);
// add_action('publish_circulars', 'sp_send_circular_notification', 10, 2);
```

### **To Customize Notification Content:**

Edit the notification functions in `push-notifications-integration.php`:

```php
function sp_send_birthday_notification($post_id, $post) {
    $title = get_the_title($post_id);
    
    // Customize these:
    $notification_title = '🎉 Birthday Wishes';
    $notification_body = "Wishing {$title} a blessed birthday!";
    
    // ... rest of function
}
```

---

## ✅ **Success Indicators**

You'll know it's working when:

1. ✅ WordPress admin shows "✅ Firebase service account configured"
2. ✅ Test notification from Settings → Test Notifications works
3. ✅ Publishing a birthday/news post sends notification automatically
4. ✅ Notifications appear on your phone within 5-10 seconds
5. ✅ Firebase Console shows increasing "Sent" count

---

## 📞 **Support**

If you encounter issues:

1. Check WordPress debug log: `/wp-content/debug.log`
2. Check Firebase Console for delivery status
3. Test with Firebase Console's "Send your first message"
4. Verify service account JSON is valid and in correct location

---

## 🎉 **You're Done!**

Once set up, notifications will be sent automatically whenever you publish:
- ✅ Birthday wishes
- ✅ News articles
- ✅ Circulars

No manual intervention needed! 🚀
