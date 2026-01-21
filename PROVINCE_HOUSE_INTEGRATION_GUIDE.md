# 🏠 Province House Integration Guide

Complete guide to integrate the `province_house` custom post type with the mobile app.

---

## 📋 **Overview**

The mobile app's "Houses" section now connects directly to your WordPress `province_house` custom post type using the REST API.

**Admin URL:** https://donboscoguwahati.org/wp-admin/edit.php?post_type=province_house

---

## 🔧 **Setup Instructions**

### **Step 1: Add WordPress Plugin Code**

1. **Open your WordPress plugin file:**
   - Go to: `wp-content/plugins/salesian-province-api/salesian-province-api.php`
   - OR create a new plugin file

2. **Add the integration code:**
   - Copy the entire contents of `province-house-rest-api.php`
   - Paste it at the end of your plugin file (before the closing `?>` tag)

3. **Save the file**

### **Step 2: Verify REST API Access**

1. **Test the endpoint in your browser:**
   ```
   https://donboscoguwahati.org/wp-json/wp/v2/province_house
   ```

2. **Expected response:**
   ```json
   [
     {
       "id": 123,
       "title": {
         "rendered": "Don Bosco Guwahati"
       },
       "acf": {
         "featured_image_url": "https://...",
         "house_address": "A.R. Baruah Road, Panbazar",
         "rector_name": "Fr. John Doe",
         "phone": "+91 361 2603531",
         "email": "rector@donboscoguwahati.org"
       }
     }
   ]
   ```

3. **With `_embed` parameter:**
   ```
   https://donboscoguwahati.org/wp-json/wp/v2/province_house?_embed=true
   ```

---

## 📱 **Mobile App Integration**

The app has been updated to:

✅ Fetch houses from `/wp-json/wp/v2/province_house` endpoint
✅ Include `_embed` parameter for featured images
✅ Sort houses alphabetically by title
✅ Fallback to old `/houses` endpoint if needed
✅ Enhanced debug logging

### **Debug Logs**

When the app loads houses, you'll see:

```
🏠 Fetching houses from: https://donboscoguwahati.org/wp-json/wp/v2/province_house
✅ Successfully fetched 15 houses from province_house
```

Or if there's an issue:

```
⚠️ province_house endpoint not available, trying fallback
```

---

## 🗂️ **Required ACF Fields**

The app expects these ACF (Advanced Custom Fields) for each house:

### **Primary Fields** (Required)

| Field Name | Type | Description | Example |
|------------|------|-------------|---------|
| `featured_image_url` | String | House image (auto-generated) | Auto from featured image |
| `house_address` | Text | Full address | "A.R. Baruah Road, Panbazar, Guwahati - 781001" |
| `rector_name` | Text | Rector/Superior name | "Fr. John Doe SDB" |

### **Contact Fields** (Optional)

| Field Name | Type | Description | Example |
|------------|------|-------------|---------|
| `phone` | Text | Primary contact | "+91 361 2603531" |
| `email` | Email | Primary email | "rector@donboscoguwahati.org" |

### **Detail Fields** (Optional)

| Field Name | Type | Description | Example |
|------------|------|-------------|---------|
| `house_description` | Textarea | About the house | "Founded in 1922..." |
| `established_year` | Text | Foundation year | "1922" |
| `community_members` | Number | Number of members | 15 |
| `works` | Textarea | Apostolic works | "School, Oratory, Youth Center" |
| `latitude` | Text | GPS latitude | "26.1841" |
| `longitude` | Text | GPS longitude | "91.7647" |

---

## 🎨 **How to Add/Edit Houses**

### **Add New House**

1. Go to: https://donboscoguwahati.org/wp-admin/post-new.php?post_type=province_house
2. Enter house name as the **Title**
3. Add a **Featured Image** (house photo)
4. Fill in **ACF fields**:
   - House Address
   - Rector Name
   - Phone
   - Email
   - Description
   - Other optional fields
5. Click **Publish**

### **Edit Existing House**

1. Go to: https://donboscoguwahati.org/wp-admin/edit.php?post_type=province_house
2. Click on the house you want to edit
3. Update fields
4. Click **Update**

### **Featured Image**

The house image is pulled from the **Featured Image**:
- Size: At least 800x600px recommended
- Format: JPG or PNG
- The app will display this as the main house photo

---

## 📊 **How It Works in the App**

### **Houses List Screen**

```
┌─────────────────────────┐
│  Houses                 │
├─────────────────────────┤
│  ┌──────────────────┐  │
│  │ [House Image]    │  │
│  │                  │  │
│  ├──────────────────┤  │
│  │ Don Bosco Guwah. │  │
│  │ 👤 Fr. John Doe  │  │
│  │ 📍 Panbazar, Guw.│  │
│  └──────────────────┘  │
│                         │
│  ┌──────────────────┐  │
│  │ [House Image]    │  │
│  │                  │  │
│  ├──────────────────┤  │
│  │ Don Bosco Shilong│  │
│  │ 👤 Fr. Peter     │  │
│  │ 📍 Laitumkhrah   │  │
│  └──────────────────┘  │
└─────────────────────────┘
```

### **House Detail Screen**

When tapping a house card:

```
┌─────────────────────────┐
│  ← Don Bosco Guwahati   │
├─────────────────────────┤
│  [Large House Image]    │
├─────────────────────────┤
│  About                  │
│  Founded in 1922...     │
│                         │
│  📍 Address             │
│  A.R. Baruah Road...    │
│  [OPEN IN MAPS]         │
│                         │
│  👤 Rector              │
│  Fr. John Doe SDB       │
│                         │
│  📞 Phone               │
│  +91 361 2603531        │
│  [CALL]                 │
│                         │
│  ✉️ Email               │
│  rector@donbosco...     │
│  [SEND EMAIL]           │
└─────────────────────────┘
```

---

## 🧪 **Testing**

### **Test REST API**

```bash
# PowerShell
Invoke-RestMethod -Uri "https://donboscoguwahati.org/wp-json/wp/v2/province_house" | ConvertTo-Json -Depth 5

# Browser
https://donboscoguwahati.org/wp-json/wp/v2/province_house?_embed=true
```

### **Test in Mobile App**

1. Install the new APK
2. Navigate to **Houses** (from menu or profile)
3. Check if houses are loading
4. Tap on a house to see details
5. Test phone, email, and maps integration

### **Check Debug Logs**

```bash
adb logcat | findstr "Fetching houses"
adb logcat | findstr "province_house"
```

Expected output:
```
🏠 Fetching houses from: .../province_house
✅ Successfully fetched 15 houses from province_house
```

---

## 🔄 **Data Flow**

```
WordPress (province_house)
         ↓
   REST API (/wp-json/wp/v2/province_house)
         ↓
WordPressService.fetchHouses()
         ↓
   HousesScreen (List View)
         ↓
HouseDetailScreen (Detail View)
```

---

## 🐛 **Troubleshooting**

### **Issue: REST API not accessible (404 error)**

**Solution:**
1. Go to: **Settings → Permalinks**
2. Click **Save Changes** (this refreshes rewrite rules)
3. Test again: `https://donboscoguwahati.org/wp-json/wp/v2/province_house`

### **Issue: ACF fields not showing in REST API**

**Solution:**
1. Verify ACF plugin is installed and active
2. Check that ACF fields are assigned to `province_house` post type
3. Clear WordPress cache (if using caching plugin)
4. Test endpoint with browser

### **Issue: Featured images not loading**

**Solution:**
1. Ensure each house has a **Featured Image** set
2. Check image URLs in REST API response
3. Verify images are publicly accessible
4. Check ACF field: `featured_image_url`

### **Issue: Houses not showing in app**

**Solution:**
1. Check if houses are published (not draft)
2. Verify REST API access in browser
3. Check app debug logs: `adb logcat | findstr "houses"`
4. Try pull-to-refresh in the app

---

## 📝 **Sample House Data**

Here's a complete example of a house entry:

### **WordPress Admin:**

**Title:** Don Bosco Guwahati

**Featured Image:** house-guwahati.jpg

**ACF Fields:**
- **House Address:** A.R. Baruah Road, Post Box – 145, Panbazar, Guwahati, Assam - 781001, India
- **Rector Name:** Fr. Provincial SDB
- **Phone:** +91 361 2603531
- **Email:** provincial@donboscoguwahati.org
- **Description:** The Provincial House and headquarters of the Province of Mary Help of Christians, established in 1922.
- **Established Year:** 1922
- **Community Members:** 12
- **Works:** Provincial Administration, Formation House, Youth Ministry
- **Latitude:** 26.1841
- **Longitude:** 91.7647

### **REST API Response:**

```json
{
  "id": 123,
  "title": {
    "rendered": "Don Bosco Guwahati"
  },
  "acf": {
    "featured_image_url": "https://donboscoguwahati.org/wp-content/uploads/2024/house-guwahati.jpg",
    "house_address": "A.R. Baruah Road, Post Box – 145, Panbazar, Guwahati, Assam - 781001, India",
    "rector_name": "Fr. Provincial SDB",
    "phone": "+91 361 2603531",
    "email": "provincial@donboscoguwahati.org",
    "house_description": "The Provincial House and headquarters...",
    "established_year": "1922",
    "community_members": 12,
    "works": "Provincial Administration, Formation House, Youth Ministry",
    "latitude": "26.1841",
    "longitude": "91.7647"
  }
}
```

---

## ✅ **Checklist**

Before deploying to production:

- [ ] WordPress plugin code added
- [ ] REST API endpoint accessible
- [ ] ACF fields configured
- [ ] All houses have featured images
- [ ] All houses have required fields (address, rector)
- [ ] Tested REST API in browser
- [ ] New APK installed on test device
- [ ] Houses loading in app
- [ ] House detail screen working
- [ ] Phone/email/maps integration working
- [ ] Pull-to-refresh working

---

## 🚀 **Next Steps**

1. **Add WordPress code** (Step 1)
2. **Test REST API** (Step 2)
3. **Configure ACF fields** (if not already done)
4. **Add/edit houses** with all required information
5. **Install new APK** on your device
6. **Test the Houses section** in the app

---

## 📞 **Need Help?**

If you encounter any issues:

1. Check the **Troubleshooting** section above
2. Verify REST API is accessible in browser
3. Check debug logs in the app
4. Review WordPress plugin code

---

**Last Updated:** January 21, 2026
**App Version:** 3.3 - Province House Integration
