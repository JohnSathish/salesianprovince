# 📸 WordPress Photo Gallery Integration - EXACT INSTRUCTIONS

## 🎯 What You're Adding

This code enables the `province_photo_album` custom post type to work with the mobile app's REST API.

---

## 📍 WHERE TO ADD THE CODE

**File:** `wp-content/plugins/salesian-province-api/salesian-province-api.php`

**Location:** After line 1273 (after the `salesian_province_api_deactivate()` function)

---

## ✂️ EXACT CODE TO ADD

Copy this ENTIRE code block and paste it after line 1273:

```php
// ============================================================================
// PROVINCE PHOTO ALBUM REST API INTEGRATION
// Added: January 2026
// Purpose: Enable province_photo_album custom post type for mobile app
// ============================================================================

/**
 * Enable REST API for province_photo_album custom post type
 */
add_filter('register_post_type_args', 'sp_enable_province_photo_album_rest', 10, 2);
function sp_enable_province_photo_album_rest($args, $post_type) {
    if ($post_type === 'province_photo_album') {
        $args['show_in_rest'] = true;
        $args['rest_base'] = 'province_photo_album';
        $args['rest_controller_class'] = 'WP_REST_Posts_Controller';
        error_log("✅ Province Photo Album REST API enabled");
    }
    return $args;
}

/**
 * Register REST API fields for province_photo_album
 */
add_action('rest_api_init', 'sp_register_province_photo_album_rest_fields');
function sp_register_province_photo_album_rest_fields() {
    // Register ACF fields
    register_rest_field('province_photo_album', 'acf', array(
        'get_callback' => 'sp_get_province_photo_album_acf',
        'schema' => null,
    ));
    
    // Register featured image URL
    register_rest_field('province_photo_album', 'featured_image_url', array(
        'get_callback' => 'sp_get_province_photo_album_featured_image',
        'schema' => array(
            'description' => 'Album cover image URL',
            'type' => 'string',
        ),
    ));
    
    error_log("✅ Province Photo Album REST fields registered");
}

/**
 * Get ACF fields for province_photo_album
 */
function sp_get_province_photo_album_acf($object, $field_name, $request) {
    $post_id = $object['id'];
    $acf_data = function_exists('get_fields') ? get_fields($post_id) : array();
    
    if (!$acf_data) {
        $acf_data = array();
    }
    
    // Add featured image URL (album cover)
    $featured_image_id = get_post_thumbnail_id($post_id);
    if ($featured_image_id) {
        $image_url = wp_get_attachment_image_url($featured_image_id, 'large');
        $acf_data['featured_image_url'] = $image_url ? $image_url : '';
    } else {
        $acf_data['featured_image_url'] = '';
    }
    
    // If ACF is not installed, try to get gallery_images from post meta
    if (empty($acf_data) || !isset($acf_data['gallery_images'])) {
        $gallery_images = get_post_meta($post_id, 'gallery_images', true);
        
        // Convert image IDs to URLs
        $image_urls = array();
        if (is_array($gallery_images)) {
            foreach ($gallery_images as $image_id) {
                $url = wp_get_attachment_image_url($image_id, 'large');
                if ($url) {
                    $image_urls[] = $url;
                }
            }
        }
        
        $acf_data['gallery_images'] = $image_urls;
    }
    
    return $acf_data;
}

/**
 * Get featured image URL for province_photo_album
 */
function sp_get_province_photo_album_featured_image($object, $field_name, $request) {
    $post_id = $object['id'];
    $featured_image_id = get_post_thumbnail_id($post_id);
    
    if ($featured_image_id) {
        $image_url = wp_get_attachment_image_url($featured_image_id, 'large');
        return $image_url ? $image_url : '';
    }
    
    return '';
}

/**
 * Admin notice for province_photo_album REST API status
 */
add_action('admin_notices', 'sp_province_photo_album_rest_api_notice');
function sp_province_photo_album_rest_api_notice() {
    $screen = get_current_screen();
    
    if ($screen && $screen->post_type === 'province_photo_album') {
        $rest_url = rest_url('wp/v2/province_photo_album');
        echo '<div class="notice notice-success">';
        echo '<p><strong>✅ REST API Enabled:</strong> Photo albums are accessible at: ';
        echo '<a href="' . esc_url($rest_url) . '" target="_blank">' . esc_html($rest_url) . '</a></p>';
        echo '</div>';
    }
}

// END PROVINCE PHOTO ALBUM INTEGRATION
// ============================================================================
```

---

## 📋 VISUAL GUIDE

Your file should look like this:

```php
// ... existing code ...

register_deactivation_hook(__FILE__, 'salesian_province_api_deactivate');
function salesian_province_api_deactivate() {
    // Flush rewrite rules
    flush_rewrite_rules();
}

// ============================================================================
// PROVINCE PHOTO ALBUM REST API INTEGRATION  👈 ADD NEW CODE HERE
// ============================================================================

add_filter('register_post_type_args', 'sp_enable_province_photo_album_rest', 10, 2);
function sp_enable_province_photo_album_rest($args, $post_type) {
    // ... rest of new code ...
}

// ... rest of new functions ...

// END PROVINCE PHOTO ALBUM INTEGRATION
// ============================================================================
```

---

## ✅ VERIFICATION STEPS

After adding the code:

### 1. **Save the File**

### 2. **Check for Errors**
- Go to WordPress Admin Dashboard
- If you see a white screen or error, there's a syntax error
- Use cPanel File Manager to fix

### 3. **Test the REST API**
Open this URL in your browser (replace with your domain):
```
https://donboscoguwahati.org/wp-json/wp/v2/province_photo_album
```

**Expected Result:** You should see JSON data with your photo albums

### 4. **Check Admin Notice**
- Go to: WordPress Admin → province_photo_album
- You should see a GREEN notice at the top:
  ```
  ✅ REST API Enabled: Photo albums are accessible at: [URL]
  ```

### 5. **Test in Mobile App**
- Open Photo Gallery in the app
- You should see photos from `province_photo_album`
- Pull down to refresh

---

## 🐛 TROUBLESHOOTING

### Problem: White screen after adding code
**Solution:** Syntax error. Check:
- All opening `{` have closing `}`
- All `function` definitions end with `}`
- No missing semicolons `;`

### Problem: REST API returns empty `[]`
**Solution:** 
- You haven't created any `province_photo_album` posts yet
- The old `gallery` posts are still working as fallback

### Problem: App shows old gallery photos
**Solution:**
- Clear app cache
- Pull to refresh in the app
- Check if `province_photo_album` has any posts

### Problem: Notice doesn't appear
**Solution:**
- The notice only shows when you're viewing the `province_photo_album` edit screen
- Not when viewing the list of all albums

---

## 📝 NOTES

- ✅ **Safe to add** - Won't break existing functionality
- ✅ **Keeps old gallery** - Both systems work together
- ✅ **No data loss** - Existing gallery posts remain intact
- ✅ **App compatible** - App checks both sources automatically

---

## 🎉 DONE!

Once you've added this code, the mobile app will be able to load photos from your `province_photo_album` custom post type.

The app will check `province_photo_album` first, then fall back to `gallery` if needed.
