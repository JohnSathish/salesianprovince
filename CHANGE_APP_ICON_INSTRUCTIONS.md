# 📱 How to Change the App Icon

## 🎯 Quick Steps

You've provided a new icon image. Here's how to replace the current app icon:

### **Step 1: Prepare Your Icon Image**

The icon you provided shows:
- Circular logo with golden border
- Blue and yellow background (wave/globe design)
- Three red figures in the center
- Professional, symbolic design

**Requirements:**
- **Format:** PNG with transparency
- **Size:** At least 1024x1024 pixels (recommended)
- **Shape:** Square (will be automatically rounded on devices)

### **Step 2: Replace the Icon File**

1. **Save your new icon** as `app_icon.png`
2. **Location:** Replace the existing file at:
   ```
   c:\salesianprovince\assets\images\app_icon.png
   ```
3. **Backup:** Keep a copy of the old icon if needed

### **Step 3: Generate Platform-Specific Icons**

Run this command to generate icons for all platforms:

```bash
flutter pub run flutter_launcher_icons
```

**What this does:**
- Generates Android icons (multiple sizes)
- Generates iOS icons (multiple sizes)
- Creates adaptive icons for Android (foreground + background)

### **Step 4: Rebuild the App**

```bash
flutter clean
flutter build apk --release
```

---

## 🎨 **Current Icon Configuration**

Location in `pubspec.yaml`:

```yaml
flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/images/app_icon.png"
  adaptive_icon_background: "#000000"
  adaptive_icon_foreground: "assets/images/app_icon.png"
  remove_alpha_ios: true
```

---

## 📋 **Detailed Steps with Commands**

### **Full Process:**

```bash
# 1. Navigate to project
cd c:\salesianprovince

# 2. Clean previous build
flutter clean

# 3. Get dependencies (includes flutter_launcher_icons)
flutter pub get

# 4. Generate new icons
flutter pub run flutter_launcher_icons

# 5. Build new APK
flutter build apk --release
```

---

## ✅ **Verification**

After rebuilding, check:

1. **In File Explorer:**
   - `android\app\src\main\res\mipmap-*\` folders should have new icons

2. **On Device:**
   - Uninstall old app
   - Install new APK
   - Check home screen for new icon

---

## 🎨 **Icon Design Tips**

Your new icon design:
- ✅ Has clear symbolism (community/unity)
- ✅ Uses contrasting colors (red, blue, yellow)
- ✅ Has golden border for premium look
- ✅ Works well at small sizes
- ✅ Represents Salesian values

**Perfect for a mobile app!**

---

## 🔧 **Advanced: Custom Adaptive Icon**

If you want separate foreground and background for Android adaptive icons:

1. Create `app_icon_foreground.png` (just the red figures)
2. Create `app_icon_background.png` (just the blue/yellow background)

Update `pubspec.yaml`:

```yaml
flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/images/app_icon.png"
  adaptive_icon_foreground: "assets/images/app_icon_foreground.png"
  adaptive_icon_background: "assets/images/app_icon_background.png"
  remove_alpha_ios: true
```

Then run `flutter pub run flutter_launcher_icons` again.

---

## 📝 **Quick Reference**

| Step | Command | Purpose |
|------|---------|---------|
| 1 | Replace `app_icon.png` | Update source icon |
| 2 | `flutter pub run flutter_launcher_icons` | Generate all sizes |
| 3 | `flutter build apk --release` | Build new APK |
| 4 | Install on device | Test new icon |

---

## 🎉 **Done!**

After following these steps, your app will have the new circular logo with the three red figures as its icon!

**New Icon Features:**
- 🔵 Blue sky/upper section
- 🟡 Yellow earth/lower section  
- 🔴 Three unified figures (community)
- 🟡 Golden border (premium)
- ⚪ Clean, modern design
