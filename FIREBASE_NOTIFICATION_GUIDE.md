# 🔔 Firebase Push Notifications - Complete Guide

## 🎯 **Your Firebase Setup Status**

Based on your Firebase Console:

- ✅ **Firebase Cloud Messaging API (V1)**: **ENABLED** (Modern)
- ❌ **Cloud Messaging API (Legacy)**: **DISABLED** (Old)
- ✅ **Sender ID**: `1091343237871`
- ✅ **Project**: `salesian-province-app-ing`

---

## ⚠️ **Why No "Server Key"?**

The Legacy API is **disabled**, so there's no "Server Key" field. This is **GOOD** - the V1 API is more secure!

**Old Method (Legacy):** Used Server Key  
**New Method (V1):** Uses Service Account JSON

---

## 🚀 **3 Ways to Send Notifications**

### **Method 1: Firebase Console** (EASIEST - Do This First!)

**Direct Link:**
```
https://console.firebase.google.com/project/salesian-province-app-ing/messaging
```

**Or Navigate:**
1. Firebase Console → Left sidebar
2. Look for **"Engage"** or **"Messaging"**
3. Click **"Messaging"**
4. Click **"Create your first campaign"**

**Steps:**
1. **Notification title:** Test Birthday 🎂
2. **Notification text:** Happy Birthday!
3. Click **"Next"**
4. **Target:** Select **"Topic"**
5. **Topic name:** `all_users`
6. Click **"Review"** → **"Publish"**

**✅ This will send a test notification to your phone!**

---

### **Method 2: Service Account (For WordPress)**

This is the modern way to send notifications from your server.

#### **Step 1: Download Service Account Key**

1. On your Cloud Messaging page, click **"Manage Service Accounts"**
2. In Google Cloud Console, find service account:
   ```
   firebase-adminsdk-xxxxx@salesian-province-app-ing.iam.gserviceaccount.com
   ```
3. Click **⋮ (three dots)** → **"Manage keys"**
4. Click **"Add Key"** → **"Create new key"** → **"JSON"**
5. Download the JSON file
6. **Save it securely!** (Don't commit to Git!)

#### **Step 2: For WordPress Integration**

I've created the PHP code in `wordpress-fcm-v1-integration.php`.

**To use it:**

1. **Open the downloaded JSON file**
2. **Copy the values** into the PHP code:
   - `project_id`
   - `private_key_id`
   - `private_key`
   - `client_email`
   - `client_id`
   - etc.

3. **Add to your WordPress plugin:**
   ```php
   // In wordpress-plugin/salesian-province-api.php
   
   // Add these methods from wordpress-fcm-v1-integration.php
   // Then hook them in __construct():
   
   add_action('transition_post_status', array($this, 'send_birthday_notification'), 10, 3);
   add_action('transition_post_status', array($this, 'send_news_notification'), 10, 3);
   ```

---

### **Method 3: PowerShell Test Script**

If you want to test from your PC using the service account:

**Requirements:**
- Service Account JSON file downloaded
- PowerShell

**I can create a script that:**
1. Reads your service account JSON
2. Gets OAuth token
3. Sends notification to FCM V1 API

**Let me know if you want this!**

---

## 📱 **Verify App is Ready**

Before testing notifications, make sure:

### **✅ Checklist:**

1. **Correct APK installed?**
   - Should be **76.5 MB**
   - Package: `com.salesianprovince.app`
   - Check: Settings → Apps → Your app → Storage

2. **App opened recently?**
   - Open the app
   - Wait 15 seconds
   - Firebase initializes and subscribes to topics

3. **Notifications enabled?**
   - Settings → Apps → Your app → Notifications → **ON**
   - All notification categories enabled

4. **Battery optimization OFF?**
   - Settings → Battery → Battery optimization
   - Your app → **Not optimized**

5. **Internet connected?**
   - WiFi or mobile data active

---

## 🔍 **Troubleshooting**

### **"No devices subscribed to topic"**

**Problem:** App hasn't subscribed yet

**Solution:**
1. Uninstall app completely
2. Restart phone
3. Install 76.5 MB APK
4. Open app and wait 15 seconds
5. Try sending notification again

---

### **Notification sent but not received**

**Check on phone:**

1. **Notification permission:**
   - Settings → Apps → Notifications → **ON**

2. **Do Not Disturb:**
   - Quick settings → **OFF**

3. **Background data:**
   - Settings → Apps → Mobile data → Allow background data

4. **Battery saver:**
   - Turn OFF battery saver mode

---

### **Can't find Messaging in Firebase Console**

**Try these:**

1. **Direct URL:**
   ```
   https://console.firebase.google.com/project/salesian-province-app-ing/messaging
   ```

2. **Check sidebar:**
   - Look under **"Engage"** section
   - Or search for "Messaging" in Firebase Console

3. **Alternative:**
   - Use Method 2 (Service Account) for testing

---

## 🎯 **What to Do RIGHT NOW**

### **Immediate Test (5 minutes):**

1. **Install the 76.5 MB APK** on your phone
2. **Open the app** and wait 15 seconds
3. **Open this URL:**
   ```
   https://console.firebase.google.com/project/salesian-province-app-ing/messaging
   ```
4. **Create notification:**
   - Title: "Test"
   - Body: "Hello!"
   - Target: Topic → `all_users`
5. **Publish** and check your phone!

---

### **For WordPress Integration (Later):**

1. **Download Service Account JSON** (see Method 2)
2. **Use the PHP code** in `wordpress-fcm-v1-integration.php`
3. **Update your plugin** with the service account credentials
4. **Test** by publishing a birthday post in WordPress

---

## 📞 **Need Help?**

**If notifications still don't work after trying Method 1:**

1. **Tell me:**
   - Did you open the Messaging URL?
   - Did you see the "Create campaign" button?
   - What happened when you sent the notification?
   - Any errors?

2. **I can help with:**
   - Finding the Messaging section
   - Creating the PowerShell test script
   - Setting up WordPress integration
   - Debugging app issues

---

## 📚 **Files Created**

- ✅ `wordpress-fcm-v1-integration.php` - WordPress notification code
- ✅ `FIREBASE_NOTIFICATION_GUIDE.md` - This guide
- ✅ `send-test-notification.ps1` - Test script (needs Server Key - not available)

---

## 🎉 **Summary**

**Your Firebase is configured correctly!**

**Next step:** Try **Method 1** (Firebase Console UI) to send your first test notification!

**URL:** https://console.firebase.google.com/project/salesian-province-app-ing/messaging

---

**Good luck! Let me know when you receive the notification!** 🚀
