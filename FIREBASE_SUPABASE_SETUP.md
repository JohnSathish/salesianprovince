# 🔥 Firebase & Supabase Setup Guide

Complete guide for setting up Push Notifications and Profile Update features.

---

## 📱 **Part 1: Firebase Setup (Push Notifications)**

### **Step 1: Create Firebase Project**

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click **"Add project"**
3. **Project name:** `Salesian Province App` (or your choice)
4. **Disable** Google Analytics (optional, not needed)
5. Click **"Create project"**

---

### **Step 2: Add Android App to Firebase**

1. In Firebase Console, click **"Add app"** → **Android**
2. **Android package name:** `com.salesianprovince.app`
   - ⚠️ **IMPORTANT:** This must match your `android/app/build.gradle.kts` applicationId
   - ✅ Your package name is: `com.salesianprovince.app`
3. **App nickname:** `Salesian Province` (optional)
4. **Debug signing certificate SHA-1:** Leave blank (not required for FCM)
5. Click **"Register app"**

---

### **Step 3: Download google-services.json**

1. Download `google-services.json` file from Firebase Console
2. Place it in: `android/app/google-services.json`
   ```
   salesianprovince/
   └── android/
       └── app/
           └── google-services.json  ← Put file here
   ```

---

### **Step 4: Update Android Configuration**

#### **A. Update `android/build.gradle`:**

Add Google services plugin:

```gradle
buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        classpath 'com.android.tools.build:gradle:8.7.3'
        classpath 'org.jetbrains.kotlin:kotlin-gradle-plugin:2.1.0'
        classpath 'com.google.gms:google-services:4.4.2'  // ← ADD THIS LINE
    }
}
```

#### **B. Update `android/app/build.gradle`:**

Add at the **END of the file** (after all other code):

```gradle
apply plugin: 'com.google.gms.google-services'  // ← ADD THIS LINE
```

---

### **Step 5: Initialize Firebase in App**

Update `lib/main.dart`:

```dart
import 'package:firebase_core/firebase_core.dart';
import 'services/firebase_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp();
  
  // Initialize Firebase Service
  await FirebaseService.instance.initialize();

  // Initialize Supabase (existing code)
  try {
    await SupabaseService.initialize();
  } catch (e) {
    debugPrint('Failed to initialize Supabase: $e');
  }

  // ... rest of main() code
}
```

---

### **Step 6: Subscribe Users to Topics**

After Firebase initialization in `main.dart`, subscribe all users to relevant topics:

```dart
// Subscribe to topics for push notifications
await FirebaseService.instance.subscribeToTopic('all_users');
await FirebaseService.instance.subscribeToTopic('birthdays');
await FirebaseService.instance.subscribeToTopic('news');
```

---

### **Step 7: Test Push Notifications**

1. **Run the app** on a real device (emulator may not work reliably for FCM)
2. Check console for **FCM Token** - you'll see:
   ```
   📱 FCM Token: ey...long-token...xyz
   ```
3. **Send test notification** from Firebase Console:
   - Go to Firebase Console → **Cloud Messaging**
   - Click **"Send your first message"**
   - **Notification title:** "Test Birthday"
   - **Notification text:** "Happy Birthday to Fr. John!"
   - Click **"Next"** → Select **Android app**
   - **Target:** Topic → Enter `birthdays`
   - Click **"Next"** → **"Review"** → **"Publish"**

---

## 🗄️ **Part 2: Supabase Setup (Profile Update)**

### **Step 1: Create Supabase Project** (If Not Already Created)

1. Go to [Supabase](https://supabase.com/)
2. Sign in / Create account
3. Click **"New project"**
4. **Name:** `Salesian Province`
5. **Database Password:** Choose a strong password (save it!)
6. **Region:** Choose closest to your users (e.g., Southeast Asia)
7. Click **"Create new project"**

---

### **Step 2: Get Supabase Credentials**

1. In Supabase Dashboard, go to **Settings** → **API**
2. Copy:
   - **Project URL** (e.g., `https://xyz.supabase.co`)
   - **anon public** key (long string)

---

### **Step 3: Configure Supabase in App**

The app already has Supabase configured in `lib/services/supabase_service.dart`.

**To update credentials:**

Run the app with Dart defines:

```bash
flutter run \
  --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=YOUR_ANON_KEY
```

**Or for production build:**

```bash
flutter build apk --release \
  --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=YOUR_ANON_KEY
```

---

### **Step 4: Create Profiles Table**

In Supabase Dashboard, go to **SQL Editor** and run:

```sql
-- Create profiles table
CREATE TABLE profiles (
  id UUID REFERENCES auth.users(id) PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT,
  phone TEXT,
  designation TEXT,
  profile_image_url TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable Row Level Security
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

-- Allow users to read and update their own profile
CREATE POLICY "Users can view their own profile"
  ON profiles
  FOR SELECT
  USING (auth.uid() = id);

CREATE POLICY "Users can update their own profile"
  ON profiles
  FOR UPDATE
  USING (auth.uid() = id);

CREATE POLICY "Users can insert their own profile"
  ON profiles
  FOR INSERT
  WITH CHECK (auth.uid() = id);
```

---

### **Step 5: Create Storage Bucket for Profile Images**

1. In Supabase Dashboard, go to **Storage**
2. Click **"New bucket"**
3. **Name:** `profile-images`
4. **Public:** ✅ Yes (so images are publicly accessible)
5. Click **"Create bucket"**

**Set Bucket Policy:**

Go to **Storage** → `profile-images` → **Policies** → **New Policy**

```sql
-- Allow authenticated users to upload their own images
CREATE POLICY "Users can upload their own profile images"
  ON storage.objects FOR INSERT
  WITH CHECK (
    bucket_id = 'profile-images' AND
    auth.uid()::text = (storage.foldername(name))[1]
  );

-- Allow public read access to all profile images
CREATE POLICY "Public can view profile images"
  ON storage.objects FOR SELECT
  USING (bucket_id = 'profile-images');
```

---

### **Step 6: Enable Authentication**

1. In Supabase Dashboard, go to **Authentication** → **Providers**
2. Enable **Email** provider
3. **Optional:** Enable **Google**, **Facebook**, etc. for social login

---

### **Step 7: Test Profile Update**

1. **Sign up a user** (you'll need to implement sign up/sign in screens)
2. Navigate to **Profile Update Screen**
3. Fill in details and upload photo
4. Click **"Save Profile"**
5. Check Supabase Dashboard → **Table Editor** → `profiles` to verify data

---

## 📬 **Part 3: WordPress Push Notifications Integration**

To automatically send push notifications when Birthday or News is published:

### **Option 1: Using WordPress Plugin** (Recommended)

Update `wordpress-plugin/salesian-province-api.php` to send FCM notifications:

**Add to plugin class:**

```php
/**
 * Send push notification via Firebase Cloud Messaging
 */
private function send_push_notification($title, $body, $topic, $data = array()) {
    $server_key = 'YOUR_FIREBASE_SERVER_KEY'; // Get from Firebase Console → Project Settings → Cloud Messaging
    
    $notification = array(
        'title' => $title,
        'body' => $body,
        'sound' => 'default',
    );
    
    $fields = array(
        'to' => '/topics/' . $topic,
        'notification' => $notification,
        'data' => $data,
        'priority' => 'high',
    );
    
    $headers = array(
        'Authorization: key=' . $server_key,
        'Content-Type: application/json',
    );
    
    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, 'https://fcm.googleapis.com/fcm/send');
    curl_setopt($ch, CURLOPT_POST, true);
    curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($fields));
    
    $result = curl_exec($ch);
    curl_close($ch);
    
    return $result;
}

/**
 * Hook: Send notification when birthday is published
 */
public function __construct() {
    // ... existing code ...
    
    // Add push notification hooks
    add_action('transition_post_status', array($this, 'send_birthday_notification'), 10, 3);
    add_action('transition_post_status', array($this, 'send_news_notification'), 10, 3);
}

/**
 * Send notification when birthday is published
 */
public function send_birthday_notification($new_status, $old_status, $post) {
    if ($post->post_type !== 'birthdays') return;
    if ($new_status !== 'publish' || $old_status === 'publish') return;
    
    $title = 'Birthday Today! 🎂';
    $body = 'Happy Birthday to ' . get_the_title($post->ID);
    
    $this->send_push_notification(
        $title,
        $body,
        'birthdays',
        array(
            'type' => 'birthday',
            'id' => $post->ID,
        )
    );
}

/**
 * Send notification when news is published
 */
public function send_news_notification($new_status, $old_status, $post) {
    if ($post->post_type !== 'post') return;
    if ($new_status !== 'publish' || $old_status === 'publish') return;
    
    $title = 'New Article Published 📰';
    $body = get_the_title($post->ID);
    
    $this->send_push_notification(
        $title,
        $body,
        'news',
        array(
            'type' => 'news',
            'id' => $post->ID,
        )
    );
}
```

**Get Firebase Server Key:**
1. Go to Firebase Console
2. **Project Settings** → **Cloud Messaging** tab
3. Scroll down to **"Project credentials"**
4. Copy **"Server key"**
5. Replace `YOUR_FIREBASE_SERVER_KEY` in code above

---

### **Option 2: Using Firebase Cloud Functions** (Advanced)

Create a Firebase Cloud Function that listens to WordPress webhooks and sends notifications.

---

## ✅ **Testing Checklist**

### **Firebase Push Notifications:**
- [ ] `google-services.json` is in `android/app/`
- [ ] Firebase initialized in `main.dart`
- [ ] FCM token appears in console when app starts
- [ ] Can send test notification from Firebase Console
- [ ] Notification appears on device
- [ ] Tapping notification opens app

### **Profile Update:**
- [ ] Supabase credentials configured
- [ ] `profiles` table created
- [ ] `profile-images` storage bucket created
- [ ] Can upload profile photo
- [ ] Can update name, email, phone, designation
- [ ] Data saved in Supabase database
- [ ] Image uploaded to Supabase storage

### **WordPress Integration:**
- [ ] WordPress plugin updated with FCM code
- [ ] Firebase Server Key configured in plugin
- [ ] Publishing birthday sends notification
- [ ] Publishing news sends notification

---

## 🚨 **Common Issues & Solutions**

### **Issue 1: "Default FirebaseApp is not initialized"**

**Solution:** Make sure `Firebase.initializeApp()` is called **before** any Firebase services:

```dart
await Firebase.initializeApp();  // Must be first
await FirebaseService.instance.initialize();  // Then this
```

---

### **Issue 2: "google-services.json not found"**

**Solution:** 
- Verify file location: `android/app/google-services.json`
- Run `flutter clean` then rebuild
- Check `applicationId` in `android/app/build.gradle` matches Firebase

---

### **Issue 3: "No FCM token received"**

**Solution:**
- Test on **real device** (not emulator)
- Check internet connection
- Verify `google-services.json` is correct
- Check Firebase Console → Cloud Messaging is enabled

---

### **Issue 4: "Supabase: Invalid API key"**

**Solution:**
- Verify `SUPABASE_URL` and `SUPABASE_ANON_KEY` are correct
- Check for extra spaces or quotes
- Use `--dart-define` when running/building app

---

### **Issue 5: "Profile image upload fails"**

**Solution:**
- Verify `profile-images` bucket exists in Supabase
- Check bucket is set to **Public**
- Verify storage policies are configured correctly
- Check internet connection

---

## 📚 **Additional Resources**

- [Firebase Documentation](https://firebase.google.com/docs)
- [Firebase Cloud Messaging Guide](https://firebase.google.com/docs/cloud-messaging/flutter/client)
- [Supabase Documentation](https://supabase.com/docs)
- [Supabase Storage Guide](https://supabase.com/docs/guides/storage)
- [Flutter Image Picker](https://pub.dev/packages/image_picker)

---

## 🎯 **What's Implemented**

| Feature | Status | Notes |
|---------|--------|-------|
| Firebase Service | ✅ Ready | `lib/services/firebase_service.dart` |
| FCM Token Management | ✅ Ready | Automatic on app start |
| Topic Subscriptions | ✅ Ready | Subscribe to `all_users`, `birthdays`, `news` |
| Foreground Notifications | ✅ Ready | Shows when app is open |
| Background Notifications | ✅ Ready | Shows when app is closed |
| Notification Tap Handling | ⚠️ Partial | Navigation TODO |
| Profile Update Screen | ✅ Ready | `lib/presentation/profile_update_screen/` |
| Photo Upload | ✅ Ready | Supabase Storage integration |
| Profile Data Save | ✅ Ready | Supabase database integration |
| Authentication | ⚠️ Required | Need to implement sign in/sign up |
| WordPress FCM Integration | ⚠️ Manual | Need to update plugin with code above |

---

## 🚀 **Next Steps**

1. **Complete Firebase Setup** following Part 1
2. **Complete Supabase Setup** following Part 2
3. **Implement Authentication** (sign in/sign up screens)
4. **Update WordPress Plugin** for automatic notifications (Part 3)
5. **Test everything** using the checklist

---

**Need help?** Check the Common Issues section or Firebase/Supabase documentation!

---

**Version:** 2.1.0  
**Last Updated:** January 21, 2026
