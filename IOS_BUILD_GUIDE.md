# 📱 iOS App Build Guide

**Date:** January 21, 2026  
**Platform:** iOS (iPhone/iPad)

---

## ⚠️ **IMPORTANT: iOS Build Requirements**

### **Critical Limitation:**

**iOS apps can ONLY be built on macOS (Mac computers) with Xcode installed.**

**Your Current Environment:**
- ❌ Operating System: **Windows 10**
- ❌ No Xcode available
- ❌ No iOS toolchain
- ✅ Android build works fine

**Apple Requirement:**
Apple requires all iOS app builds to be done on macOS with Xcode. This is a hard requirement and cannot be bypassed.

---

## 🎯 **YOUR OPTIONS**

### **Option 1: Build on a Mac** (Recommended)

**If you have access to a Mac:**

1. **Copy your project to Mac:**
   ```bash
   # On Windows, zip the project
   # Copy to Mac via USB, network, or cloud storage
   ```

2. **Install Flutter on Mac:**
   ```bash
   # Download from: https://flutter.dev/docs/get-started/install/macos
   ```

3. **Install Xcode:**
   ```bash
   # Download from Mac App Store
   # Open Xcode and install command line tools
   xcode-select --install
   ```

4. **Open project and build:**
   ```bash
   cd /path/to/salesianprovince
   flutter clean
   flutter pub get
   flutter build ios
   ```

5. **Open in Xcode to create IPA:**
   ```bash
   open ios/Runner.xcworkspace
   # Then: Product → Archive → Distribute App
   ```

---

### **Option 2: Cloud Build Service** (Easy, No Mac Needed!)

**Use a cloud service to build iOS apps online:**

#### **A. Codemagic (Recommended)** ✅

**Free tier available!**

1. **Sign up:** https://codemagic.io
2. **Connect your repository** (GitHub, GitLab, Bitbucket)
3. **Configure build:**
   ```yaml
   workflows:
     ios-workflow:
       name: iOS Workflow
       instance_type: mac_mini
       environment:
         flutter: 3.35.4
       scripts:
         - flutter pub get
         - flutter build ios --release --no-codesign
       artifacts:
         - build/ios/iphoneos/*.app
   ```
4. **Click "Start Build"**
5. **Download IPA** when complete

**Benefits:**
- ✅ No Mac needed
- ✅ Automated builds
- ✅ Free tier available
- ✅ Easy setup

---

#### **B. GitHub Actions** (Free!)

**Use GitHub's macOS runners:**

1. **Push code to GitHub**

2. **Create workflow file:** `.github/workflows/ios.yml`
   ```yaml
   name: iOS Build
   
   on:
     push:
       branches: [ main ]
   
   jobs:
     build:
       runs-on: macos-latest
       
       steps:
       - uses: actions/checkout@v3
       
       - uses: subosito/flutter-action@v2
         with:
           flutter-version: '3.35.4'
       
       - run: flutter pub get
       
       - run: flutter build ios --release --no-codesign
       
       - name: Upload IPA
         uses: actions/upload-artifact@v3
         with:
           name: ios-build
           path: build/ios/iphoneos/*.app
   ```

3. **Push to GitHub** → Build runs automatically

4. **Download artifacts** from Actions tab

**Benefits:**
- ✅ Completely free
- ✅ Automated on every push
- ✅ No additional services needed

---

#### **C. Bitrise** (Professional)

**Website:** https://www.bitrise.io

**Setup:**
1. Sign up and connect repository
2. Select iOS workflow template
3. Configure Flutter version
4. Add build steps
5. Set up certificates/provisioning profiles
6. Run build

**Benefits:**
- ✅ Professional features
- ✅ Good for teams
- ✅ Free tier available

---

#### **D. App Center (Microsoft)**

**Website:** https://appcenter.ms

**Setup:**
1. Create account
2. Add new iOS app
3. Connect repository
4. Configure build settings
5. Add certificates
6. Start build

**Benefits:**
- ✅ Microsoft backed
- ✅ Distribution included
- ✅ Analytics

---

### **Option 3: Rent a Mac in Cloud**

**Services that provide remote Mac access:**

#### **MacStadium**
- Website: https://www.macstadium.com
- Pay per hour for Mac access
- Full macOS environment

#### **MacinCloud**
- Website: https://www.macincloud.com
- Remote Mac desktop
- Pay as you go

**Setup:**
1. Sign up for service
2. Connect to remote Mac
3. Install Xcode and Flutter
4. Build your app
5. Download IPA

---

### **Option 4: Ask Someone with a Mac**

**Simplest option if you know someone with a Mac:**

1. **Prepare your project:**
   ```bash
   # On Windows
   flutter clean
   # Zip the entire project folder
   ```

2. **Send to Mac user:**
   - Email, USB drive, or cloud storage
   - Include this guide

3. **Mac user runs:**
   ```bash
   # Unzip project
   cd salesianprovince
   flutter pub get
   flutter build ios
   ```

4. **Create IPA in Xcode:**
   - Open `ios/Runner.xcworkspace` in Xcode
   - Product → Archive
   - Distribute App → Ad Hoc or App Store
   - Save IPA file

5. **Send IPA back to you**

---

## 🔧 **RECOMMENDED APPROACH FOR YOU**

### **Best Option: GitHub Actions** (Free & Automated)

**Why this is best for you:**
- ✅ **Free** - No cost
- ✅ **No Mac needed** - Runs on GitHub's macOS servers
- ✅ **Automated** - Builds on every push
- ✅ **Easy setup** - Just add one file
- ✅ **Reliable** - GitHub's infrastructure

**Quick Setup:**

1. **Create GitHub repository:**
   ```bash
   cd c:\salesianprovince
   git init
   git add .
   git commit -m "Initial commit"
   git remote add origin https://github.com/YOUR_USERNAME/salesianprovince.git
   git push -u origin main
   ```

2. **Add workflow file:**
   Create: `.github/workflows/ios.yml`
   ```yaml
   name: iOS Build
   
   on:
     workflow_dispatch:  # Manual trigger
   
   jobs:
     build-ios:
       runs-on: macos-latest
       
       steps:
       - name: Checkout code
         uses: actions/checkout@v3
       
       - name: Setup Flutter
         uses: subosito/flutter-action@v2
         with:
           flutter-version: '3.35.4'
           channel: 'stable'
       
       - name: Install dependencies
         run: flutter pub get
       
       - name: Build iOS
         run: flutter build ios --release --no-codesign
       
       - name: Upload iOS Build
         uses: actions/upload-artifact@v3
         with:
           name: ios-app
           path: build/ios/iphoneos/Runner.app
   ```

3. **Push and build:**
   ```bash
   git add .github/workflows/ios.yml
   git commit -m "Add iOS build workflow"
   git push
   ```

4. **Trigger build:**
   - Go to GitHub → Actions tab
   - Click "iOS Build" workflow
   - Click "Run workflow"
   - Wait for build to complete

5. **Download:**
   - Click on completed workflow
   - Download "ios-app" artifact
   - Unzip to get Runner.app

---

## 📋 **STEP-BY-STEP: GITHUB ACTIONS**

### **Complete Setup Guide:**

**Step 1: Initialize Git**
```bash
cd c:\salesianprovince
git init
git add .
git commit -m "Flutter app with Provincial Message"
```

**Step 2: Create GitHub Repository**
- Go to https://github.com/new
- Name: `salesianprovince`
- Create repository
- Copy the repository URL

**Step 3: Push Code**
```bash
git remote add origin https://github.com/YOUR_USERNAME/salesianprovince.git
git branch -M main
git push -u origin main
```

**Step 4: Add Workflow File**

Create file: `.github/workflows/ios.yml`

```yaml
name: Build iOS App

on:
  workflow_dispatch:
  push:
    branches: [ main ]

jobs:
  build:
    name: Build iOS
    runs-on: macos-13
    
    steps:
      - name: Checkout repository
        uses: actions/checkout@v4
      
      - name: Setup Flutter
        uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.35.4'
          channel: 'stable'
          cache: true
      
      - name: Flutter Doctor
        run: flutter doctor -v
      
      - name: Install Dependencies
        run: flutter pub get
      
      - name: Build iOS (No Codesign)
        run: |
          flutter build ios --release --no-codesign
      
      - name: Create IPA-like Archive
        run: |
          cd build/ios/iphoneos
          mkdir -p Payload
          mv Runner.app Payload/
          zip -r ../../../SalesianProvince.zip Payload
      
      - name: Upload iOS Build
        uses: actions/upload-artifact@v4
        with:
          name: ios-build
          path: SalesianProvince.zip
          retention-days: 30
```

**Step 5: Push Workflow**
```bash
git add .github/workflows/ios.yml
git commit -m "Add iOS build workflow"
git push
```

**Step 6: Run Build**
- Go to GitHub → Your repository
- Click "Actions" tab
- Click "Build iOS App" workflow
- Click "Run workflow" button
- Select "main" branch
- Click "Run workflow"

**Step 7: Wait for Build**
- Build takes ~10-15 minutes
- Watch progress in Actions tab
- Green checkmark = success

**Step 8: Download Build**
- Click on completed workflow run
- Scroll to "Artifacts" section
- Click "ios-build" to download
- Unzip to get `SalesianProvince.zip`

**Step 9: Extract App**
- Unzip `SalesianProvince.zip`
- Inside Payload folder → `Runner.app`
- This is your iOS app!

---

## 📱 **TESTING iOS APP**

### **Option A: TestFlight** (Recommended)

**For real devices:**

1. **Need a Mac with Xcode** for this step
2. **Open Runner.app in Xcode**
3. **Product → Archive**
4. **Distribute → TestFlight**
5. **Upload to App Store Connect**
6. **Invite testers via email**

### **Option B: iOS Simulator** (Mac Only)

**For testing on Mac:**

```bash
# Install to simulator
xcrun simctl install booted build/ios/iphoneos/Runner.app

# Or run directly
flutter run -d "iPhone 15"
```

### **Option C: Direct Install** (Development Only)

**Need:**
- Mac with Xcode
- iPhone connected via USB
- Apple Developer account

**Steps:**
1. Open project in Xcode
2. Select your device
3. Click Run
4. App installs on device

---

## 🎯 **COMPARISON: BUILD OPTIONS**

| Option | Cost | Mac Needed | Difficulty | Time | Recommended |
|--------|------|------------|------------|------|-------------|
| **Own Mac** | Free* | ✅ Yes | Easy | 30 min | ⭐⭐⭐ |
| **GitHub Actions** | Free | ❌ No | Easy | 15 min | ⭐⭐⭐⭐⭐ |
| **Codemagic** | Free tier | ❌ No | Easy | 20 min | ⭐⭐⭐⭐ |
| **Bitrise** | Free tier | ❌ No | Medium | 30 min | ⭐⭐⭐ |
| **Rent Mac** | $25-50/mo | ❌ No | Hard | Variable | ⭐⭐ |
| **Friend's Mac** | Free | ✅ Yes | Easy | 30 min | ⭐⭐⭐⭐ |

**Best for You:** 🏆 **GitHub Actions** (Free, No Mac, Automated)

---

## 📝 **IOS BUILD FILES**

### **What You'll Get:**

**From Flutter Build:**
```
build/ios/iphoneos/Runner.app
```

**For Distribution:**
- **IPA file** (created in Xcode)
- Required for TestFlight and App Store
- Can't be created without Xcode

**For Testing:**
- **Runner.app** (from GitHub Actions)
- Can be run in simulator
- Need Mac to use it

---

## 🔒 **CERTIFICATES & PROVISIONING**

### **For App Store Distribution:**

**Requirements:**
1. **Apple Developer Account** ($99/year)
2. **Development Certificate**
3. **Distribution Certificate**
4. **Provisioning Profile**

**Setup:**
1. Go to https://developer.apple.com
2. Certificates, Identifiers & Profiles
3. Create App ID for: `com.salesianprovince.app`
4. Create certificates
5. Create provisioning profiles
6. Download and install in Xcode

**For GitHub Actions:**
- Need to add certificates as secrets
- More complex setup
- Guide available online

---

## ⚡ **QUICK START: GITHUB ACTIONS**

### **Fastest Way to Build iOS:**

**5-Minute Setup:**

```bash
# 1. Initialize Git
cd c:\salesianprovince
git init
git add .
git commit -m "Initial commit"

# 2. Create GitHub repo and push
# (Create repo on GitHub first)
git remote add origin YOUR_GITHUB_URL
git push -u origin main

# 3. Add workflow file (copy from above)
# Create: .github/workflows/ios.yml

# 4. Push workflow
git add .github/workflows/ios.yml
git commit -m "Add iOS workflow"
git push

# 5. Run build on GitHub Actions
# (Go to GitHub → Actions → Run workflow)

# 6. Download build artifact
# (When complete, download from Actions tab)
```

**Done! You have an iOS build!** 🎉

---

## 🐛 **TROUBLESHOOTING**

### **Common Issues:**

**Issue: "Xcode not found"**
- **On Mac:** Install Xcode from App Store
- **On GitHub Actions:** Use `macos-latest` runner

**Issue: "Provisioning profile not found"**
- Use `--no-codesign` flag for testing
- For distribution, need proper certificates

**Issue: "Pod install failed"**
```bash
cd ios
pod install
cd ..
flutter build ios
```

**Issue: "Build takes too long"**
- GitHub Actions: 10-15 minutes is normal
- Enable caching in workflow

---

## ✅ **SUMMARY**

**Your Situation:**
- ❌ Windows PC (can't build iOS natively)
- ✅ Android builds work fine
- ✅ Project is ready for iOS

**Best Solution:**
- 🏆 **Use GitHub Actions** (free, automated, no Mac needed)
- Alternative: Codemagic or Bitrise
- Last resort: Rent Mac or ask friend

**Next Steps:**
1. Choose an option from above
2. Follow the step-by-step guide
3. Build your iOS app
4. Test on iPhone/iPad

---

## 📞 **NEED HELP?**

**Resources:**
- Flutter iOS docs: https://flutter.dev/docs/deployment/ios
- GitHub Actions: https://docs.github.com/en/actions
- Codemagic: https://docs.codemagic.io/flutter/
- Flutter Community: https://flutter.dev/community

---

**🎯 RECOMMENDED: Set up GitHub Actions for free, automated iOS builds!**

**No Mac needed - builds run on GitHub's servers!** ☁️
