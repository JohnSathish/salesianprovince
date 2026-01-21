<?php
/**
 * Province Photo Album REST API Integration
 * 
 * Add this code to your WordPress plugin to enable REST API for province_photo_album
 */

// ============================================
// ENABLE REST API FOR PROVINCE_PHOTO_ALBUM
// ============================================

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

// ============================================
// ADD ACF FIELDS TO REST API
// ============================================

add_action('rest_api_init', 'sp_register_province_photo_album_rest_fields');
function sp_register_province_photo_album_rest_fields() {
    register_rest_field('province_photo_album', 'acf', array(
        'get_callback' => 'sp_get_province_photo_album_acf',
        'schema' => null,
    ));
    
    register_rest_field('province_photo_album', 'featured_image_url', array(
        'get_callback' => 'sp_get_province_photo_album_featured_image',
        'schema' => array(
            'description' => 'Album cover image URL',
            'type' => 'string',
        ),
    ));
    
    error_log("✅ Province Photo Album REST fields registered");
}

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

function sp_get_province_photo_album_featured_image($object, $field_name, $request) {
    $post_id = $object['id'];
    $featured_image_id = get_post_thumbnail_id($post_id);
    
    if ($featured_image_id) {
        $image_url = wp_get_attachment_image_url($featured_image_id, 'large');
        return $image_url ? $image_url : '';
    }
    
    return '';
}

// ============================================
// ADMIN NOTICE
// ============================================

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
?>
