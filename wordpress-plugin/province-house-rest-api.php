<?php
/**
 * Province House REST API Integration
 * 
 * This code enables REST API access for the province_house custom post type
 * and exposes ACF fields including the featured image URL.
 * 
 * INSTALLATION:
 * Add this code to your existing WordPress plugin (e.g., salesian-province-api.php)
 * or create a new plugin file.
 */

// ============================================
// ENABLE REST API FOR PROVINCE_HOUSE
// ============================================

/**
 * Enable REST API for existing province_house custom post type
 * This filter modifies the post type registration to include REST API support
 */
add_filter('register_post_type_args', 'sp_enable_province_house_rest', 10, 2);

function sp_enable_province_house_rest($args, $post_type) {
    if ($post_type === 'province_house') {
        $args['show_in_rest'] = true;
        $args['rest_base'] = 'province_house';
        $args['rest_controller_class'] = 'WP_REST_Posts_Controller';
    }
    return $args;
}

// ============================================
// ADD ACF FIELDS TO REST API RESPONSE
// ============================================

/**
 * Register ACF fields to REST API for province_house
 * This makes ACF fields accessible via the REST API
 */
add_action('rest_api_init', 'sp_register_province_house_rest_fields');

function sp_register_province_house_rest_fields() {
    // Register ACF fields
    register_rest_field('province_house', 'acf', array(
        'get_callback' => 'sp_get_province_house_acf',
        'schema' => null,
    ));
    
    // Register featured image URL directly
    register_rest_field('province_house', 'featured_image_url', array(
        'get_callback' => 'sp_get_province_house_featured_image',
        'schema' => array(
            'description' => 'Featured image URL',
            'type' => 'string',
        ),
    ));
}

/**
 * Get ACF fields for province_house
 */
function sp_get_province_house_acf($object, $field_name, $request) {
    $acf_data = get_fields($object['id']);
    
    if (!$acf_data) {
        $acf_data = array();
    }
    
    // Add featured image URL to ACF data
    $featured_image_id = get_post_thumbnail_id($object['id']);
    if ($featured_image_id) {
        $image_url = wp_get_attachment_image_url($featured_image_id, 'large');
        $acf_data['featured_image_url'] = $image_url ? $image_url : '';
    } else {
        $acf_data['featured_image_url'] = '';
    }
    
    return $acf_data;
}

/**
 * Get featured image URL for province_house
 */
function sp_get_province_house_featured_image($object, $field_name, $request) {
    $featured_image_id = get_post_thumbnail_id($object['id']);
    
    if ($featured_image_id) {
        $image_url = wp_get_attachment_image_url($featured_image_id, 'large');
        return $image_url ? $image_url : '';
    }
    
    return '';
}

// ============================================
// ENABLE _EMBED PARAMETER
// ============================================

/**
 * Allow _embed parameter to include featured media
 * This is already handled by WordPress core when show_in_rest is true
 */

// ============================================
// TEST ENDPOINT ACCESS
// ============================================

/**
 * To test if the REST API is working, visit:
 * https://donboscoguwahati.org/wp-json/wp/v2/province_house
 * 
 * With embed parameter:
 * https://donboscoguwahati.org/wp-json/wp/v2/province_house?_embed=true
 * 
 * Single house:
 * https://donboscoguwahati.org/wp-json/wp/v2/province_house/{id}
 */

// ============================================
// EXPECTED ACF FIELDS
// ============================================

/**
 * The app expects these ACF fields for province_house:
 * 
 * Required Fields:
 * - featured_image_url (string) - Main house image (auto-generated from featured image)
 * - house_address (text) - Full address of the house
 * - rector_name (text) - Name of the rector/superior
 * 
 * Optional Fields (for detail view):
 * - phone (text) - Primary contact phone
 * - email (email) - Primary contact email
 * - house_description (textarea) - Detailed description
 * - latitude (text) - For Google Maps integration
 * - longitude (text) - For Google Maps integration
 * - established_year (text) - Year the house was established
 * - community_members (number) - Number of community members
 * - works (textarea) - Description of apostolic works
 * 
 * Example ACF field setup in WordPress:
 * 
 * Field Group: "Province House Details"
 * - house_address (Text)
 * - rector_name (Text)
 * - phone (Text)
 * - email (Email)
 * - house_description (Textarea)
 * - latitude (Text)
 * - longitude (Text)
 * - established_year (Text)
 * - community_members (Number)
 * - works (Textarea)
 */

// ============================================
// ADMIN NOTICES
// ============================================

/**
 * Display admin notice to confirm REST API is enabled
 */
add_action('admin_notices', 'sp_province_house_rest_api_notice');

function sp_province_house_rest_api_notice() {
    $screen = get_current_screen();
    
    // Only show on province_house edit screen
    if ($screen && $screen->post_type === 'province_house') {
        $rest_url = rest_url('wp/v2/province_house');
        
        echo '<div class="notice notice-success">';
        echo '<p><strong>✅ REST API Enabled:</strong> Houses are accessible at: ';
        echo '<a href="' . esc_url($rest_url) . '" target="_blank">' . esc_html($rest_url) . '</a></p>';
        echo '</div>';
    }
}

?>
