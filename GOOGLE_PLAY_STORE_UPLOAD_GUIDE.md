# 📱 Google Play Store Upload Guide

**Date:** January 21, 2026  
**App:** Salesian Province Mobile App  
**Platform:** Android

---

## 🎯 **COMPLETE PLAY STORE UPLOAD GUIDE**

This guide will walk you through uploading your Android app to the Google Play Store.

---

## 📋 **PREREQUISITES**

### **What You Need:**

✅ **Google Account**
- Gmail account for Play Console

✅ **Registration Fee**
- $25 USD (one-time payment)
- Accepts credit/debit cards
- Non-refundable

✅ **App Bundle (AAB)**
- We need to build this (I'll help you)
- Play Store requires AAB (not APK) for new apps

✅ **App Assets**
- App icon (512×512 PNG)
- Feature graphic (1024×500)
- Screenshots (at least 2)
- Short & full description
- Privacy policy URL

✅ **Legal Requirements**
- Privacy policy (required)
- Terms of service (recommended)
- Contact information

---

## 🚀 **STEP-BY-STEP GUIDE**

### **STEP 1: Build App Bundle (AAB)**

**What is AAB?**
- Android App Bundle (AAB) is the new format required by Google Play
- Smaller download sizes for users
- Optimized for different devices

**Build AAB:**

```powershell
cd c:\salesianprovince

# Clean previous builds
flutter clean

# Build App Bundle (AAB)
flutter build appbundle --release

# Output location:
# build\app\outputs\bundle\release\app-release.aab
```

**Verify AAB Created:**
```powershell
dir build\app\outputs\bundle\release\app-release.aab
```

**File Size:** ~30-50 MB (smaller than APK)

---

### **STEP 2: Create Google Play Console Account**

**2.1 - Go to Play Console:**
```
https://play.google.com/console/signup
```

**2.2 - Sign in with Google Account**
- Use your organization's Gmail
- Or create a new one for the province

**2.3 - Accept Agreement**
- Read and accept Play Console Developer Agreement
- Agree to Google Play Developer Distribution Agreement

**2.4 - Pay Registration Fee**
- Fee: $25 USD (one-time)
- Payment methods: Credit card, debit card
- Enter billing information
- Click "Complete Purchase"

**2.5 - Complete Account Details**
- Developer name: "Salesian Province of Mary Help of Christians"
- Email address (public): province@salesianprovince.org
- Phone number (optional)
- Website (optional): https://donboscoguwahati.org

**Processing Time:** 24-48 hours for account verification

---

### **STEP 3: Create Your App**

**3.1 - Click "Create app"**
```
https://play.google.com/console/create
```

**3.2 - Fill Basic Information**

**App Details:**
- **App name:** Salesian Province - Mary Help of Christians
- **Default language:** English (United States)
- **App or game:** App
- **Free or paid:** Free

**Declarations:**
- ☑️ App follows Play Console Developer Policy
- ☑️ App complies with US export laws

**3.3 - Click "Create app"**

---

### **STEP 4: Set Up App Dashboard**

**4.1 - Dashboard Overview**

You'll see tasks to complete:
```
Set up your app
├─ Store presence (Store listing, Graphics)
├─ Store settings (App category, Tags)
├─ Production (Countries, Pricing)
└─ App content (Privacy policy, Content rating)
```

---

### **STEP 5: Store Listing**

**5.1 - Go to "Store presence" → "Main store listing"**

**App Details:**

**App name:**
```
Salesian Province - Mary Help of Christians
```

**Short description:** (80 characters max)
```
Official app of Salesian Province, Guwahati. News, events, and community updates.
```

**Full description:** (4000 characters max)
```
Welcome to the official mobile app of the Salesian Province of Mary Help of Christians, Guwahati!

🙏 ABOUT US
The Salesian Province of Mary Help of Christians, Guwahati, serves the Catholic community and youth across Northeast India. Founded on the principles of St. John Bosco, we are committed to education, spiritual growth, and community development.

✨ FEATURES

📰 Latest News & Updates
- Stay informed with province news and announcements
- Read circulars and important messages
- Push notifications for breaking news

🎂 Birthday Wishes
- Celebrate birthdays of our community members
- Send digital birthday greetings
- Never miss a special day

📅 Upcoming Events
- Browse all province events and activities
- Get event reminders and notifications
- Add events to your calendar

🏠 Houses Directory
- Find contact information for all Salesian houses
- Location maps and directions
- Direct call and email options

📸 Photo Gallery
- Browse photos from province activities
- View event albums and memories
- Share photos with the community

👤 User Profile
- Manage your personal information
- Customize notification preferences
- Stay connected with the community

📱 ABOUT THE APP
This app provides a convenient way for Salesians, lay collaborators, alumni, and friends of Don Bosco to stay connected with our province activities, receive important updates, and participate in our mission for the young.

🌟 OUR MISSION
To accompany young people, help them discover the meaning of life, and lead them to become good Christians and upright citizens, following the spirit of St. John Bosco.

📞 CONTACT
Province of Mary Help of Christians
A. R. Baruah Road, Panbazar
Guwahati, Assam, India - 781001
Phone: (0361) 2603531
Website: https://donboscoguwahati.org

Join us in our mission! Download the app today.
```

**5.2 - App Icon**

**Requirements:**
- Size: 512×512 pixels
- Format: PNG (32-bit)
- No transparency
- No rounded corners (Google adds them)

**Your Icon Location:**
```
c:\salesianprovince\assets\images\app_icon.png
```

**Prepare for Upload:**
1. Open `app_icon.png` in image editor
2. Resize to exactly 512×512 pixels
3. Save as PNG (no transparency)
4. Upload to Play Console

---

**5.3 - Feature Graphic**

**Requirements:**
- Size: 1024×500 pixels
- Format: PNG or JPG
- No transparency

**Create Feature Graphic:**

**Option A: Use Canva (Easy)**
1. Go to: https://www.canva.com
2. Create custom size: 1024×500
3. Add your branding:
   - Province logo
   - App name
   - "Official Mobile App"
   - Key features icons
   - Background colors matching your theme
4. Download as PNG
5. Upload to Play Console

**Option B: Use Image Editor**
1. Create blank image: 1024×500
2. Add background (use your app colors)
3. Add text: "Salesian Province - Mary Help of Christians"
4. Add tagline: "Stay Connected, Stay Informed"
5. Add app icon/logo
6. Save as PNG

**Color Scheme (from your app):**
- Primary: Navy Blue (#1A237E)
- Secondary: Purple (#7B1FA2)
- Accent: Bright Purple (#9C27B0)
- Gold accents for highlights

---

**5.4 - Screenshots**

**Requirements:**
- At least 2 screenshots required
- Minimum: 320×320 pixels
- Maximum: 3840×3840 pixels
- Format: PNG or JPG
- Recommended: Phone screenshots (1080×1920 or similar)

**How to Capture Screenshots:**

**Method 1: From Emulator**
```powershell
flutter run

# In emulator, navigate through app
# Press Ctrl + S to save screenshot
# Or use emulator's camera button
```

**Method 2: From Physical Device**
```powershell
# Connect phone via USB
flutter run

# Take screenshots on phone
# Transfer to PC
```

**Method 3: Use ADB**
```powershell
# Take screenshot via ADB
adb shell screencap -p /sdcard/screenshot.png
adb pull /sdcard/screenshot.png
```

**Recommended Screenshots (at least 5-8):**
1. **Home Screen** - Showing hero carousel and main sections
2. **Provincial Message** - Beautiful golden card
3. **Upcoming Events** - Event list with scrolling
4. **Latest News** - News section
5. **Birthday Wishes** - Birthday card
6. **Photo Gallery** - Gallery view
7. **Houses Directory** - Contact information
8. **Profile** - User profile section

**Screenshot Tips:**
- Show actual content (not lorem ipsum)
- Use light/colorful screens (avoid dark screens)
- Show best features
- Clean, professional look
- No sensitive information
- Portrait orientation preferred

---

**5.5 - App Category**

**Primary Category:**
- News & Magazines

**Or:**
- Social

**Tags (Optional):**
- Religious
- Community
- News
- Events
- Catholic
- Education

---

**5.6 - Contact Details**

**Email:** province@salesianprovince.org  
**Phone:** +91 361 2603531 (optional)  
**Website:** https://donboscoguwahati.org

---

### **STEP 6: Privacy Policy**

**REQUIRED!** Google Play requires a privacy policy for all apps.

**6.1 - Create Privacy Policy**

**Option A: Use Privacy Policy Generator**
- https://www.privacypolicygenerator.info/
- https://app-privacy-policy-generator.nisrulz.com/

**Option B: Host on Your Website**
- Add page: https://donboscoguwahati.org/app-privacy-policy
- Include required sections (see below)

**Privacy Policy Must Include:**

```markdown
# Privacy Policy for Salesian Province Mobile App

Last updated: [Date]

## Information We Collect
- User profile information (name, email, phone - optional)
- Device information for push notifications
- App usage analytics

## How We Use Information
- To provide app functionality
- To send push notifications about province news and events
- To improve app experience

## Third-Party Services
- Firebase (Push notifications)
- Supabase (User profiles)
- WordPress (Content management)

## Data Security
We implement security measures to protect your information.

## Your Rights
- Access your data
- Delete your account
- Opt-out of notifications

## Contact Us
Email: province@salesianprovince.org
Address: A. R. Baruah Road, Panbazar, Guwahati, India - 781001
```

**6.2 - Add Privacy Policy URL**

Go to: **App content** → **Privacy policy**
```
https://donboscoguwahati.org/app-privacy-policy
```

---

### **STEP 7: Content Rating**

**7.1 - Go to "App content" → "Content rating"**

**7.2 - Start Questionnaire**

**Select Rating Authority:**
- IARC (International Age Rating Coalition)

**Answer Questions:**
- Violence: None
- Sexual content: None
- Bad language: None
- Drugs/alcohol: None
- Gambling: None
- Controlled substances: None
- **Religious content: Yes** (Catholic/Christian content)
- User-generated content: No
- User interactions: Limited (profile updates)

**Result:** Likely **Everyone** or **PEGI 3**

---

### **STEP 8: Target Audience**

**8.1 - Go to "App content" → "Target audience"**

**Target Age:**
- ☑️ Ages 13 and over
- ☑️ Ages 18 and over

**Primary Age Group:** Adults

**App Appeals to Children:** No

---

### **STEP 9: Data Safety**

**9.1 - Go to "App content" → "Data safety"**

**Data Collection:**
- ☑️ Yes, app collects data

**Data Types Collected:**
- ☑️ Personal info (name, email - optional)
- ☑️ Device ID (for push notifications)
- ☑️ App interactions (analytics)

**Data Usage:**
- App functionality
- Communications (push notifications)
- Analytics

**Data Sharing:**
- No data shared with third parties

**Security Practices:**
- ☑️ Data encrypted in transit
- ☑️ User can request data deletion
- ☑️ Data retention policy

---

### **STEP 10: Upload App Bundle (AAB)**

**10.1 - Go to "Release" → "Production"**

**10.2 - Create New Release**
- Click "Create new release"

**10.3 - Upload AAB**
```
Upload: build\app\outputs\bundle\release\app-release.aab
```

**10.4 - Release Name**
```
Version: 1.0.0
Release notes:
- Initial release
- News and updates
- Event calendar
- Birthday wishes
- Photo gallery
- Houses directory
- User profiles
- Push notifications
```

---

### **STEP 11: Countries and Pricing**

**11.1 - Go to "Production" → "Countries / regions"**

**Select Countries:**
- ☑️ India (required)
- ☑️ Other countries (optional)

**Pricing:**
- Free

**Distribution:**
- Google Play

---

### **STEP 12: Review and Publish**

**12.1 - Review All Sections**

Make sure all have green checkmarks:
- ✅ Store listing
- ✅ Privacy policy
- ✅ Content rating
- ✅ Target audience
- ✅ Data safety
- ✅ App bundle uploaded
- ✅ Countries selected

**12.2 - Submit for Review**
- Click "Send for review"
- Or "Start rollout to Production"

**12.3 - Wait for Review**
- **Processing time:** 1-7 days (usually 2-3 days)
- Google will email you updates
- You can check status in Play Console

---

## 📊 **REVIEW PROCESS**

### **What Google Reviews:**

✅ **Technical Quality**
- App stability (no crashes)
- Performance
- Security

✅ **Policy Compliance**
- Content policies
- User data policies
- Monetization policies

✅ **Metadata Quality**
- Store listing accuracy
- Screenshots match app
- Description matches functionality

### **Review Timeline:**

```
Submit → Processing → Review → Published
  ↓         ↓           ↓         ↓
 1 hour   6-24 hours  1-3 days  Instant
```

**Total Time:** Usually 2-4 days

---

## 🎉 **AFTER APPROVAL**

### **Your App is Live!**

**Play Store URL:**
```
https://play.google.com/store/apps/details?id=com.salesianprovince.app
```

**Share with Users:**
- Post on website
- Share on social media
- Send to province members
- Include in newsletters

---

## 📈 **POST-LAUNCH**

### **Monitor Your App:**

**Play Console Dashboard:**
- Downloads and installs
- User ratings and reviews
- Crash reports
- User feedback

**Respond to Reviews:**
- Reply to user reviews
- Address complaints
- Thank positive reviewers

**Update Regularly:**
- Fix bugs
- Add new features
- Update content

---

## 🔄 **FUTURE UPDATES**

### **How to Update Your App:**

**1. Build New Version:**
```powershell
# Update version in pubspec.yaml
version: 1.0.1+2  # Increment version

# Build new AAB
flutter build appbundle --release
```

**2. Upload to Play Console:**
- Go to: Production → Create new release
- Upload new AAB
- Add release notes
- Submit for review

**3. Rollout:**
- Staged rollout (10% → 50% → 100%)
- Or full rollout immediately

---

## 💰 **COSTS**

### **One-Time:**
- **Developer Registration:** $25 USD

### **Ongoing:**
- **None!** Google Play doesn't charge:
  - No monthly fees
  - No annual fees
  - No per-download fees
  - Free hosting
  - Free distribution

---

## 🛠️ **TROUBLESHOOTING**

### **Common Issues:**

**Issue: "You need to use a different package name"**
- **Solution:** Package name already taken
- Change in: `android/app/build.gradle.kts`
- Use: `com.salesianprovince.guwahati.app`

**Issue: "Upload failed - Signature verification failed"**
- **Solution:** Need to sign AAB
- Use signing key (I'll help if needed)

**Issue: "Privacy policy URL not accessible"**
- **Solution:** Make sure URL is public
- Test in incognito browser
- Must be HTTPS

**Issue: "Screenshots don't meet requirements"**
- **Solution:** 
  - Minimum 2 screenshots
  - Minimum 320×320 pixels
  - PNG or JPG format

---

## 📋 **CHECKLIST**

### **Before Submission:**

- [ ] **Google Play Console account** created ($25 paid)
- [ ] **App Bundle (AAB)** built
- [ ] **App icon** 512×512 PNG prepared
- [ ] **Feature graphic** 1024×500 created
- [ ] **Screenshots** captured (at least 2, recommended 5-8)
- [ ] **Privacy policy** written and hosted
- [ ] **Store listing** completed:
  - [ ] App name
  - [ ] Short description
  - [ ] Full description
  - [ ] Category
  - [ ] Contact email
- [ ] **Content rating** completed
- [ ] **Target audience** set
- [ ] **Data safety** filled
- [ ] **Countries** selected
- [ ] **Pricing** set (Free)
- [ ] **Release notes** written
- [ ] **All sections** have green checkmarks
- [ ] **Submit for review** clicked

---

## 🎯 **QUICK START COMMANDS**

### **Build App Bundle Now:**

```powershell
cd c:\salesianprovince

# Clean
flutter clean

# Get dependencies
flutter pub get

# Build AAB
flutter build appbundle --release

# Verify output
dir build\app\outputs\bundle\release\app-release.aab
```

**Output File:**
```
build\app\outputs\bundle\release\app-release.aab
```

**File Size:** ~30-50 MB

---

## 📞 **NEED HELP?**

**Google Play Console Help:**
- https://support.google.com/googleplay/android-developer/

**Play Console:**
- https://play.google.com/console

**Developer Policy:**
- https://play.google.com/about/developer-content-policy/

---

## ✅ **SUMMARY**

**Process Overview:**
1. **Build AAB** (10 minutes)
2. **Create Play Console account** ($25, 1-2 days)
3. **Create app** (5 minutes)
4. **Complete store listing** (30-60 minutes)
5. **Upload AAB** (5 minutes)
6. **Submit for review** (1 minute)
7. **Wait for approval** (2-4 days)
8. **App live!** 🎉

**Total Time:** ~3-5 days (including review)

**Total Cost:** $25 USD (one-time)

---

**🚀 Ready to publish your app!**

**Start by building the AAB:**
```powershell
flutter build appbundle --release
```

**Then create your Play Console account!** 🎉
