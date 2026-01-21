<?php
/**
 * Plugin Name: Salesian Province API
 * Plugin URI: https://donboscoguwahati.org
 * Description: Custom plugin for managing birthdays, circulars, news, events, gallery, houses, and about content for the Salesian Province mobile app. No third-party dependencies required!
 * Version: 2.1.0
 * Author: Province of Mary Help of Christians, Guwahati
 * Author URI: https://donboscoguwahati.org
 * License: GPL v2 or later
 * Text Domain: salesian-province-api
 */

// Exit if accessed directly
if (!defined('ABSPATH')) {
    exit;
}

/**
 * Main plugin class
 */
class Salesian_Province_API {
    
    /**
     * Plugin version
     */
    const VERSION = '2.1.0';
    
    /**
     * Constructor
     */
    public function __construct() {
        // Register custom post types
        add_action('init', array($this, 'register_post_types'));
        
        // Add meta boxes
        add_action('add_meta_boxes', array($this, 'add_meta_boxes'));
        
        // Save meta data
        add_action('save_post', array($this, 'save_meta_data'));
        
        // Add custom fields to REST API
        add_action('rest_api_init', array($this, 'register_rest_fields'));
        
        // Add admin menu
        add_action('admin_menu', array($this, 'add_admin_menu'));
        
        // Enqueue admin styles
        add_action('admin_enqueue_scripts', array($this, 'enqueue_admin_styles'));
    }
    
    /**
     * Register custom post types
     */
    public function register_post_types() {
        // Register Birthdays Post Type
        register_post_type('birthdays', array(
            'labels' => array(
                'name' => __('Birthdays', 'salesian-province-api'),
                'singular_name' => __('Birthday', 'salesian-province-api'),
                'add_new' => __('Add New Birthday', 'salesian-province-api'),
                'add_new_item' => __('Add New Birthday', 'salesian-province-api'),
                'edit_item' => __('Edit Birthday', 'salesian-province-api'),
                'new_item' => __('New Birthday', 'salesian-province-api'),
                'view_item' => __('View Birthday', 'salesian-province-api'),
                'search_items' => __('Search Birthdays', 'salesian-province-api'),
                'not_found' => __('No birthdays found', 'salesian-province-api'),
                'not_found_in_trash' => __('No birthdays found in trash', 'salesian-province-api'),
                'menu_name' => __('Birthdays', 'salesian-province-api'),
            ),
            'public' => true,
            'has_archive' => true,
            'show_in_rest' => true, // CRITICAL for REST API
            'rest_base' => 'birthdays',
            'menu_icon' => 'dashicons-birthday',
            'supports' => array('title', 'editor', 'thumbnail', 'excerpt'),
            'capability_type' => 'post',
            'show_in_menu' => true,
            'menu_position' => 5,
            'rewrite' => array('slug' => 'birthdays'),
        ));
        
        // Register Circulars/Notifications Post Type
        register_post_type('circulars', array(
            'labels' => array(
                'name' => __('Circulars', 'salesian-province-api'),
                'singular_name' => __('Circular', 'salesian-province-api'),
                'add_new' => __('Add New Circular', 'salesian-province-api'),
                'add_new_item' => __('Add New Circular', 'salesian-province-api'),
                'edit_item' => __('Edit Circular', 'salesian-province-api'),
                'new_item' => __('New Circular', 'salesian-province-api'),
                'view_item' => __('View Circular', 'salesian-province-api'),
                'search_items' => __('Search Circulars', 'salesian-province-api'),
                'not_found' => __('No circulars found', 'salesian-province-api'),
                'not_found_in_trash' => __('No circulars found in trash', 'salesian-province-api'),
                'menu_name' => __('Circulars', 'salesian-province-api'),
            ),
            'public' => true,
            'has_archive' => true,
            'show_in_rest' => true, // CRITICAL for REST API
            'rest_base' => 'circulars',
            'menu_icon' => 'dashicons-megaphone',
            'supports' => array('title', 'editor', 'thumbnail', 'excerpt'),
            'capability_type' => 'post',
            'show_in_menu' => true,
            'menu_position' => 6,
            'rewrite' => array('slug' => 'circulars'),
        ));
        
        // Register Hero Sliders Post Type
        register_post_type('hero_sliders', array(
            'labels' => array(
                'name' => __('Hero Sliders', 'salesian-province-api'),
                'singular_name' => __('Hero Slider', 'salesian-province-api'),
                'add_new' => __('Add New Slide', 'salesian-province-api'),
                'add_new_item' => __('Add New Hero Slide', 'salesian-province-api'),
                'edit_item' => __('Edit Hero Slide', 'salesian-province-api'),
                'new_item' => __('New Hero Slide', 'salesian-province-api'),
                'view_item' => __('View Hero Slide', 'salesian-province-api'),
                'search_items' => __('Search Hero Slides', 'salesian-province-api'),
                'not_found' => __('No hero slides found', 'salesian-province-api'),
                'not_found_in_trash' => __('No hero slides found in trash', 'salesian-province-api'),
                'menu_name' => __('Hero Carousel', 'salesian-province-api'),
            ),
            'public' => true,
            'has_archive' => false,
            'show_in_rest' => true, // CRITICAL for REST API
            'rest_base' => 'hero_sliders',
            'menu_icon' => 'dashicons-images-alt2',
            'supports' => array('title', 'thumbnail'),
            'capability_type' => 'post',
            'show_in_menu' => true,
            'menu_position' => 4,
            'rewrite' => array('slug' => 'hero-sliders'),
        ));
        
        // Register About Province Post Type (Single page content)
        register_post_type('about_province', array(
            'labels' => array(
                'name' => __('About Province', 'salesian-province-api'),
                'singular_name' => __('About Province', 'salesian-province-api'),
                'edit_item' => __('Edit About Province', 'salesian-province-api'),
                'view_item' => __('View About Province', 'salesian-province-api'),
                'menu_name' => __('About Province', 'salesian-province-api'),
            ),
            'public' => true,
            'has_archive' => false,
            'show_in_rest' => true,
            'rest_base' => 'about_province',
            'menu_icon' => 'dashicons-admin-home',
            'supports' => array('title', 'editor', 'thumbnail'),
            'capability_type' => 'post',
            'show_in_menu' => true,
            'menu_position' => 7,
            'rewrite' => array('slug' => 'about-province'),
        ));
        
        // Register Upcoming Events Post Type
        register_post_type('upcoming_events', array(
            'labels' => array(
                'name' => __('Upcoming Events', 'salesian-province-api'),
                'singular_name' => __('Event', 'salesian-province-api'),
                'add_new' => __('Add New Event', 'salesian-province-api'),
                'add_new_item' => __('Add New Event', 'salesian-province-api'),
                'edit_item' => __('Edit Event', 'salesian-province-api'),
                'new_item' => __('New Event', 'salesian-province-api'),
                'view_item' => __('View Event', 'salesian-province-api'),
                'search_items' => __('Search Events', 'salesian-province-api'),
                'not_found' => __('No events found', 'salesian-province-api'),
                'not_found_in_trash' => __('No events found in trash', 'salesian-province-api'),
                'menu_name' => __('Upcoming Events', 'salesian-province-api'),
            ),
            'public' => true,
            'has_archive' => true,
            'show_in_rest' => true,
            'rest_base' => 'upcoming_events',
            'menu_icon' => 'dashicons-calendar-alt',
            'supports' => array('title', 'editor', 'thumbnail', 'excerpt'),
            'capability_type' => 'post',
            'show_in_menu' => true,
            'menu_position' => 8,
            'rewrite' => array('slug' => 'events'),
        ));
        
        // Register Gallery Post Type
        register_post_type('gallery', array(
            'labels' => array(
                'name' => __('Gallery', 'salesian-province-api'),
                'singular_name' => __('Gallery Album', 'salesian-province-api'),
                'add_new' => __('Add New Album', 'salesian-province-api'),
                'add_new_item' => __('Add New Gallery Album', 'salesian-province-api'),
                'edit_item' => __('Edit Gallery Album', 'salesian-province-api'),
                'new_item' => __('New Gallery Album', 'salesian-province-api'),
                'view_item' => __('View Gallery Album', 'salesian-province-api'),
                'search_items' => __('Search Gallery', 'salesian-province-api'),
                'not_found' => __('No gallery albums found', 'salesian-province-api'),
                'not_found_in_trash' => __('No gallery albums found in trash', 'salesian-province-api'),
                'menu_name' => __('Gallery', 'salesian-province-api'),
            ),
            'public' => true,
            'has_archive' => true,
            'show_in_rest' => true,
            'rest_base' => 'gallery',
            'menu_icon' => 'dashicons-format-gallery',
            'supports' => array('title', 'editor', 'thumbnail'),
            'capability_type' => 'post',
            'show_in_menu' => true,
            'menu_position' => 9,
            'rewrite' => array('slug' => 'gallery'),
        ));
        
        // Register Houses Post Type
        register_post_type('houses', array(
            'labels' => array(
                'name' => __('Houses', 'salesian-province-api'),
                'singular_name' => __('House', 'salesian-province-api'),
                'add_new' => __('Add New House', 'salesian-province-api'),
                'add_new_item' => __('Add New House', 'salesian-province-api'),
                'edit_item' => __('Edit House', 'salesian-province-api'),
                'new_item' => __('New House', 'salesian-province-api'),
                'view_item' => __('View House', 'salesian-province-api'),
                'search_items' => __('Search Houses', 'salesian-province-api'),
                'not_found' => __('No houses found', 'salesian-province-api'),
                'not_found_in_trash' => __('No houses found in trash', 'salesian-province-api'),
                'menu_name' => __('Houses', 'salesian-province-api'),
            ),
            'public' => true,
            'has_archive' => true,
            'show_in_rest' => true,
            'rest_base' => 'houses',
            'menu_icon' => 'dashicons-building',
            'supports' => array('title', 'editor', 'thumbnail', 'excerpt'),
            'capability_type' => 'post',
            'show_in_menu' => true,
            'menu_position' => 10,
            'rewrite' => array('slug' => 'houses'),
        ));
    }
    
    /**
     * Add meta boxes for custom fields
     */
    public function add_meta_boxes() {
        // Birthday meta box
        add_meta_box(
            'birthday_details',
            __('Birthday Details', 'salesian-province-api'),
            array($this, 'render_birthday_meta_box'),
            'birthdays',
            'normal',
            'high'
        );
        
        // Circular meta box
        add_meta_box(
            'circular_details',
            __('Circular Details', 'salesian-province-api'),
            array($this, 'render_circular_meta_box'),
            'circulars',
            'normal',
            'high'
        );
        
        // Hero Slider meta box
        add_meta_box(
            'hero_slider_details',
            __('Hero Slide Details', 'salesian-province-api'),
            array($this, 'render_hero_slider_meta_box'),
            'hero_sliders',
            'normal',
            'high'
        );
        
        // Upcoming Events meta box
        add_meta_box(
            'event_details',
            __('Event Details', 'salesian-province-api'),
            array($this, 'render_event_meta_box'),
            'upcoming_events',
            'normal',
            'high'
        );
        
        // Gallery meta box
        add_meta_box(
            'gallery_details',
            __('Gallery Images', 'salesian-province-api'),
            array($this, 'render_gallery_meta_box'),
            'gallery',
            'normal',
            'high'
        );
        
        // Houses meta box
        add_meta_box(
            'house_details',
            __('House Details', 'salesian-province-api'),
            array($this, 'render_house_meta_box'),
            'houses',
            'normal',
            'high'
        );
    }
    
    /**
     * Render birthday meta box
     */
    public function render_birthday_meta_box($post) {
        // Add nonce for security
        wp_nonce_field('birthday_meta_box', 'birthday_meta_box_nonce');
        
        // Get current values
        $birthday_date = get_post_meta($post->ID, '_birthday_date', true);
        $birthday_message = get_post_meta($post->ID, '_birthday_message', true);
        $designation = get_post_meta($post->ID, '_designation', true);
        
        // Default message
        if (empty($birthday_message)) {
            $birthday_message = 'Wishing you a blessed birthday filled with God\'s grace';
        }
        ?>
        <div class="salesian-meta-box">
            <p>
                <label for="birthday_date"><strong><?php _e('Birthday Date:', 'salesian-province-api'); ?></strong></label><br>
                <input type="date" id="birthday_date" name="birthday_date" value="<?php echo esc_attr($birthday_date); ?>" style="width: 100%; max-width: 300px;">
                <br><small><?php _e('Select the birthday date', 'salesian-province-api'); ?></small>
            </p>
            
            <p>
                <label for="designation"><strong><?php _e('Designation:', 'salesian-province-api'); ?></strong></label><br>
                <select id="designation" name="designation" style="width: 100%; max-width: 300px;">
                    <option value="">-- Select --</option>
                    <option value="Fr." <?php selected($designation, 'Fr.'); ?>>Fr. (Father)</option>
                    <option value="Br." <?php selected($designation, 'Br.'); ?>>Br. (Brother)</option>
                    <option value="Sr." <?php selected($designation, 'Sr.'); ?>>Sr. (Sister)</option>
                    <option value="Rev." <?php selected($designation, 'Rev.'); ?>>Rev. (Reverend)</option>
                    <option value="Deacon" <?php selected($designation, 'Deacon'); ?>>Deacon</option>
                </select>
                <br><small><?php _e('Select the person\'s designation', 'salesian-province-api'); ?></small>
            </p>
            
            <p>
                <label for="birthday_message"><strong><?php _e('Birthday Message:', 'salesian-province-api'); ?></strong></label><br>
                <textarea id="birthday_message" name="birthday_message" rows="3" style="width: 100%;"><?php echo esc_textarea($birthday_message); ?></textarea>
                <br><small><?php _e('Birthday greeting message', 'salesian-province-api'); ?></small>
            </p>
            
            <div class="notice notice-info inline">
                <p><strong><?php _e('Important:', 'salesian-province-api'); ?></strong></p>
                <ul>
                    <li><?php _e('Set the <strong>Featured Image</strong> (person\'s photo) in the sidebar →', 'salesian-province-api'); ?></li>
                    <li><?php _e('Use the <strong>Title</strong> field above for the person\'s full name', 'salesian-province-api'); ?></li>
                </ul>
            </div>
        </div>
        <?php
    }
    
    /**
     * Render circular meta box
     */
    public function render_circular_meta_box($post) {
        // Add nonce for security
        wp_nonce_field('circular_meta_box', 'circular_meta_box_nonce');
        
        // Get current values
        $has_attachment = get_post_meta($post->ID, '_has_attachment', true);
        $attachment_type = get_post_meta($post->ID, '_attachment_type', true);
        $attachment_url = get_post_meta($post->ID, '_attachment_url', true);
        $attachment_name = get_post_meta($post->ID, '_attachment_name', true);
        ?>
        <div class="salesian-meta-box">
            <p>
                <label>
                    <input type="checkbox" id="has_attachment" name="has_attachment" value="1" <?php checked($has_attachment, '1'); ?>>
                    <strong><?php _e('This circular has an attachment', 'salesian-province-api'); ?></strong>
                </label>
            </p>
            
            <div id="attachment_fields" style="<?php echo $has_attachment ? '' : 'display:none;'; ?>">
                <p>
                    <label for="attachment_type"><strong><?php _e('Attachment Type:', 'salesian-province-api'); ?></strong></label><br>
                    <select id="attachment_type" name="attachment_type" style="width: 100%; max-width: 300px;">
                        <option value="pdf" <?php selected($attachment_type, 'pdf'); ?>>PDF Document</option>
                        <option value="image" <?php selected($attachment_type, 'image'); ?>>Image</option>
                        <option value="link" <?php selected($attachment_type, 'link'); ?>>External Link</option>
                    </select>
                </p>
                
                <p>
                    <label for="attachment_url"><strong><?php _e('Attachment URL:', 'salesian-province-api'); ?></strong></label><br>
                    <input type="url" id="attachment_url" name="attachment_url" value="<?php echo esc_url($attachment_url); ?>" style="width: 100%;" placeholder="https://example.com/document.pdf">
                    <br>
                    <button type="button" class="button" id="upload_attachment_button"><?php _e('Upload File', 'salesian-province-api'); ?></button>
                    <br><small><?php _e('Upload a file or paste the URL', 'salesian-province-api'); ?></small>
                </p>
                
                <p>
                    <label for="attachment_name"><strong><?php _e('Attachment Name:', 'salesian-province-api'); ?></strong></label><br>
                    <input type="text" id="attachment_name" name="attachment_name" value="<?php echo esc_attr($attachment_name); ?>" style="width: 100%;" placeholder="Provincial_Circular_Jan_2026.pdf">
                    <br><small><?php _e('Friendly name for the attachment', 'salesian-province-api'); ?></small>
                </p>
            </div>
            
            <div class="notice notice-info inline">
                <p><strong><?php _e('Tips:', 'salesian-province-api'); ?></strong></p>
                <ul>
                    <li><?php _e('Featured Image is optional but recommended for better visibility', 'salesian-province-api'); ?></li>
                    <li><?php _e('For PDFs, upload them to Media Library first, then paste the URL', 'salesian-province-api'); ?></li>
                </ul>
            </div>
        </div>
        
        <script>
        jQuery(document).ready(function($) {
            // Toggle attachment fields
            $('#has_attachment').change(function() {
                if ($(this).is(':checked')) {
                    $('#attachment_fields').slideDown();
                } else {
                    $('#attachment_fields').slideUp();
                }
            });
            
            // Media uploader
            $('#upload_attachment_button').click(function(e) {
                e.preventDefault();
                
                var mediaUploader = wp.media({
                    title: '<?php _e('Upload Attachment', 'salesian-province-api'); ?>',
                    button: {
                        text: '<?php _e('Use this file', 'salesian-province-api'); ?>'
                    },
                    multiple: false
                });
                
                mediaUploader.on('select', function() {
                    var attachment = mediaUploader.state().get('selection').first().toJSON();
                    $('#attachment_url').val(attachment.url);
                    $('#attachment_name').val(attachment.filename);
                });
                
                mediaUploader.open();
            });
        });
        </script>
        <?php
    }
    
    /**
     * Render hero slider meta box
     */
    public function render_hero_slider_meta_box($post) {
        // Add nonce for security
        wp_nonce_field('hero_slider_meta_box', 'hero_slider_meta_box_nonce');
        
        // Get current values
        $slide_title = get_post_meta($post->ID, '_slide_title', true);
        $slide_subtitle = get_post_meta($post->ID, '_slide_subtitle', true);
        $button_text = get_post_meta($post->ID, '_button_text', true);
        $button_action = get_post_meta($post->ID, '_button_action', true);
        $slide_order = get_post_meta($post->ID, '_slide_order', true);
        
        // Default values
        if (empty($button_text)) {
            $button_text = 'Learn More';
        }
        if (empty($slide_order)) {
            $slide_order = '0';
        }
        ?>
        <div class="salesian-meta-box">
            <p>
                <label for="slide_title"><strong><?php _e('Slide Title:', 'salesian-province-api'); ?></strong></label><br>
                <input type="text" id="slide_title" name="slide_title" value="<?php echo esc_attr($slide_title); ?>" style="width: 100%;" placeholder="Welcome to Our Community">
                <br><small><?php _e('Main heading text displayed on the slide', 'salesian-province-api'); ?></small>
            </p>
            
            <p>
                <label for="slide_subtitle"><strong><?php _e('Slide Subtitle:', 'salesian-province-api'); ?></strong></label><br>
                <input type="text" id="slide_subtitle" name="slide_subtitle" value="<?php echo esc_attr($slide_subtitle); ?>" style="width: 100%;" placeholder="Serving Northeast India with Faith">
                <br><small><?php _e('Secondary text below the title', 'salesian-province-api'); ?></small>
            </p>
            
            <p>
                <label for="button_text"><strong><?php _e('Button Text:', 'salesian-province-api'); ?></strong></label><br>
                <input type="text" id="button_text" name="button_text" value="<?php echo esc_attr($button_text); ?>" style="width: 100%; max-width: 300px;" placeholder="Learn More">
                <br><small><?php _e('Text displayed on the button (e.g., "Learn More", "Explore", "Join Us")', 'salesian-province-api'); ?></small>
            </p>
            
            <p>
                <label for="button_action"><strong><?php _e('Button Action:', 'salesian-province-api'); ?></strong></label><br>
                <select id="button_action" name="button_action" style="width: 100%; max-width: 400px;">
                    <option value="">-- No Action --</option>
                    <option value="/news-screen" <?php selected($button_action, '/news-screen'); ?>>News Screen</option>
                    <option value="/events-screen" <?php selected($button_action, '/events-screen'); ?>>Events Screen</option>
                    <option value="/notifications-screen" <?php selected($button_action, '/notifications-screen'); ?>>Notifications Screen</option>
                    <option value="/photo-gallery-screen" <?php selected($button_action, '/photo-gallery-screen'); ?>>Photo Gallery</option>
                    <option value="/profile-screen" <?php selected($button_action, '/profile-screen'); ?>>Profile Screen</option>
                </select>
                <br><small><?php _e('Where the button takes users when tapped', 'salesian-province-api'); ?></small>
            </p>
            
            <p>
                <label for="slide_order"><strong><?php _e('Display Order:', 'salesian-province-api'); ?></strong></label><br>
                <input type="number" id="slide_order" name="slide_order" value="<?php echo esc_attr($slide_order); ?>" style="width: 100px;" min="0" step="1">
                <br><small><?php _e('Lower numbers appear first (0, 1, 2, etc.)', 'salesian-province-api'); ?></small>
            </p>
            
            <div class="notice notice-info inline">
                <p><strong><?php _e('Important:', 'salesian-province-api'); ?></strong></p>
                <ul>
                    <li><?php _e('Set the <strong>Featured Image</strong> (hero image) in the sidebar → This is the background image for the slide', 'salesian-province-api'); ?></li>
                    <li><?php _e('Recommended image size: <strong>1920x1080 pixels</strong> (16:9 aspect ratio)', 'salesian-province-api'); ?></li>
                    <li><?php _e('Use the <strong>Title</strong> field above for internal reference (e.g., "Home Slide 1")', 'salesian-province-api'); ?></li>
                    <li><?php _e('Slides are displayed in order from lowest to highest', 'salesian-province-api'); ?></li>
                </ul>
            </div>
        </div>
        <?php
    }
    
    /**
     * Render event meta box
     */
    public function render_event_meta_box($post) {
        // Add nonce for security
        wp_nonce_field('event_meta_box', 'event_meta_box_nonce');
        
        // Get current values
        $event_date = get_post_meta($post->ID, '_event_date', true);
        $event_time = get_post_meta($post->ID, '_event_time', true);
        $event_location = get_post_meta($post->ID, '_event_location', true);
        ?>
        <div class="salesian-meta-box">
            <p>
                <label for="event_date"><strong><?php _e('Event Date:', 'salesian-province-api'); ?></strong></label><br>
                <input type="date" id="event_date" name="event_date" value="<?php echo esc_attr($event_date); ?>" style="width: 100%; max-width: 300px;">
                <br><small><?php _e('Date when the event will take place', 'salesian-province-api'); ?></small>
            </p>
            
            <p>
                <label for="event_time"><strong><?php _e('Event Time:', 'salesian-province-api'); ?></strong></label><br>
                <input type="time" id="event_time" name="event_time" value="<?php echo esc_attr($event_time); ?>" style="width: 100%; max-width: 300px;">
                <br><small><?php _e('Time when the event starts', 'salesian-province-api'); ?></small>
            </p>
            
            <p>
                <label for="event_location"><strong><?php _e('Event Location:', 'salesian-province-api'); ?></strong></label><br>
                <input type="text" id="event_location" name="event_location" value="<?php echo esc_attr($event_location); ?>" style="width: 100%;" placeholder="e.g., Don Bosco Hall, Guwahati">
                <br><small><?php _e('Where the event will be held', 'salesian-province-api'); ?></small>
            </p>
            
            <div class="notice notice-info inline">
                <p><strong><?php _e('Note:', 'salesian-province-api'); ?></strong></p>
                <ul>
                    <li><?php _e('Set the <strong>Featured Image</strong> in the sidebar for the event banner', 'salesian-province-api'); ?></li>
                    <li><?php _e('Use the <strong>Content Editor</strong> above for detailed event description', 'salesian-province-api'); ?></li>
                </ul>
            </div>
        </div>
        <?php
    }
    
    /**
     * Render gallery meta box
     */
    public function render_gallery_meta_box($post) {
        // Add nonce for security
        wp_nonce_field('gallery_meta_box', 'gallery_meta_box_nonce');
        
        // Get current gallery images
        $gallery_images = get_post_meta($post->ID, '_gallery_images', true);
        if (!is_array($gallery_images)) {
            $gallery_images = array();
        }
        ?>
        <div class="salesian-meta-box">
            <p><strong><?php _e('Gallery Images:', 'salesian-province-api'); ?></strong></p>
            
            <div id="gallery-images-container">
                <?php if (!empty($gallery_images)): ?>
                    <?php foreach ($gallery_images as $index => $image_id): ?>
                        <?php $image_url = wp_get_attachment_url($image_id); ?>
                        <div class="gallery-image-item" style="display: inline-block; margin: 10px; position: relative;">
                            <img src="<?php echo esc_url($image_url); ?>" style="width: 150px; height: 150px; object-fit: cover; border: 2px solid #ddd; border-radius: 5px;">
                            <button type="button" class="button remove-gallery-image" data-index="<?php echo $index; ?>" style="position: absolute; top: 0; right: 0; background: red; color: white;">×</button>
                            <input type="hidden" name="gallery_images[]" value="<?php echo esc_attr($image_id); ?>">
                        </div>
                    <?php endforeach; ?>
                <?php endif; ?>
            </div>
            
            <p>
                <button type="button" class="button" id="add-gallery-images"><?php _e('Add Images', 'salesian-province-api'); ?></button>
                <br><small><?php _e('Click to add multiple images to this gallery album', 'salesian-province-api'); ?></small>
            </p>
            
            <div class="notice notice-info inline">
                <p><strong><?php _e('Note:', 'salesian-province-api'); ?></strong></p>
                <ul>
                    <li><?php _e('Use the <strong>Featured Image</strong> as the album cover', 'salesian-province-api'); ?></li>
                    <li><?php _e('Add multiple images using the "Add Images" button above', 'salesian-province-api'); ?></li>
                    <li><?php _e('Recommended image size: <strong>1200x800 pixels</strong>', 'salesian-province-api'); ?></li>
                </ul>
            </div>
        </div>
        
        <script>
        jQuery(document).ready(function($) {
            var frame;
            
            $('#add-gallery-images').on('click', function(e) {
                e.preventDefault();
                
                if (frame) {
                    frame.open();
                    return;
                }
                
                frame = wp.media({
                    title: 'Select Gallery Images',
                    button: { text: 'Add to Gallery' },
                    multiple: true
                });
                
                frame.on('select', function() {
                    var attachments = frame.state().get('selection').toJSON();
                    var container = $('#gallery-images-container');
                    
                    attachments.forEach(function(attachment) {
                        var html = '<div class="gallery-image-item" style="display: inline-block; margin: 10px; position: relative;">' +
                            '<img src="' + attachment.url + '" style="width: 150px; height: 150px; object-fit: cover; border: 2px solid #ddd; border-radius: 5px;">' +
                            '<button type="button" class="button remove-gallery-image" style="position: absolute; top: 0; right: 0; background: red; color: white;">×</button>' +
                            '<input type="hidden" name="gallery_images[]" value="' + attachment.id + '">' +
                            '</div>';
                        container.append(html);
                    });
                });
                
                frame.open();
            });
            
            $(document).on('click', '.remove-gallery-image', function() {
                $(this).closest('.gallery-image-item').remove();
            });
        });
        </script>
        <?php
    }
    
    /**
     * Render house meta box
     */
    public function render_house_meta_box($post) {
        // Add nonce for security
        wp_nonce_field('house_meta_box', 'house_meta_box_nonce');
        
        // Get current values
        $house_address = get_post_meta($post->ID, '_house_address', true);
        $house_phone = get_post_meta($post->ID, '_house_phone', true);
        $house_email = get_post_meta($post->ID, '_house_email', true);
        $rector_name = get_post_meta($post->ID, '_rector_name', true);
        ?>
        <div class="salesian-meta-box">
            <p>
                <label for="house_address"><strong><?php _e('Address:', 'salesian-province-api'); ?></strong></label><br>
                <textarea id="house_address" name="house_address" rows="3" style="width: 100%;" placeholder="Full address of the house"><?php echo esc_textarea($house_address); ?></textarea>
                <br><small><?php _e('Complete address of the Salesian house', 'salesian-province-api'); ?></small>
            </p>
            
            <p>
                <label for="house_phone"><strong><?php _e('Phone Number:', 'salesian-province-api'); ?></strong></label><br>
                <input type="text" id="house_phone" name="house_phone" value="<?php echo esc_attr($house_phone); ?>" style="width: 100%; max-width: 300px;" placeholder="+91 361 1234567">
                <br><small><?php _e('Contact phone number', 'salesian-province-api'); ?></small>
            </p>
            
            <p>
                <label for="house_email"><strong><?php _e('Email Address:', 'salesian-province-api'); ?></strong></label><br>
                <input type="email" id="house_email" name="house_email" value="<?php echo esc_attr($house_email); ?>" style="width: 100%; max-width: 400px;" placeholder="info@example.com">
                <br><small><?php _e('Contact email address', 'salesian-province-api'); ?></small>
            </p>
            
            <p>
                <label for="rector_name"><strong><?php _e('Rector Name:', 'salesian-province-api'); ?></strong></label><br>
                <input type="text" id="rector_name" name="rector_name" value="<?php echo esc_attr($rector_name); ?>" style="width: 100%;" placeholder="Fr. John Doe SDB">
                <br><small><?php _e('Name of the current Rector', 'salesian-province-api'); ?></small>
            </p>
            
            <div class="notice notice-info inline">
                <p><strong><?php _e('Note:', 'salesian-province-api'); ?></strong></p>
                <ul>
                    <li><?php _e('Set the <strong>Featured Image</strong> in the sidebar for the house photo', 'salesian-province-api'); ?></li>
                    <li><?php _e('Use the <strong>Content Editor</strong> above for detailed house information', 'salesian-province-api'); ?></li>
                </ul>
            </div>
        </div>
        <?php
    }
    
    /**
     * Save meta data
     */
    public function save_meta_data($post_id) {
        // Check if autosave
        if (defined('DOING_AUTOSAVE') && DOING_AUTOSAVE) {
            return;
        }
        
        // Save birthday meta data
        if (isset($_POST['birthday_meta_box_nonce']) && wp_verify_nonce($_POST['birthday_meta_box_nonce'], 'birthday_meta_box')) {
            if (isset($_POST['birthday_date'])) {
                update_post_meta($post_id, '_birthday_date', sanitize_text_field($_POST['birthday_date']));
            }
            
            if (isset($_POST['designation'])) {
                update_post_meta($post_id, '_designation', sanitize_text_field($_POST['designation']));
            }
            
            if (isset($_POST['birthday_message'])) {
                update_post_meta($post_id, '_birthday_message', sanitize_textarea_field($_POST['birthday_message']));
            }
        }
        
        // Save circular meta data
        if (isset($_POST['circular_meta_box_nonce']) && wp_verify_nonce($_POST['circular_meta_box_nonce'], 'circular_meta_box')) {
            $has_attachment = isset($_POST['has_attachment']) ? '1' : '0';
            update_post_meta($post_id, '_has_attachment', $has_attachment);
            
            if ($has_attachment === '1') {
                if (isset($_POST['attachment_type'])) {
                    update_post_meta($post_id, '_attachment_type', sanitize_text_field($_POST['attachment_type']));
                }
                
                if (isset($_POST['attachment_url'])) {
                    update_post_meta($post_id, '_attachment_url', esc_url_raw($_POST['attachment_url']));
                }
                
                if (isset($_POST['attachment_name'])) {
                    update_post_meta($post_id, '_attachment_name', sanitize_text_field($_POST['attachment_name']));
                }
            }
        }
        
        // Save hero slider meta data
        if (isset($_POST['hero_slider_meta_box_nonce']) && wp_verify_nonce($_POST['hero_slider_meta_box_nonce'], 'hero_slider_meta_box')) {
            if (isset($_POST['slide_title'])) {
                update_post_meta($post_id, '_slide_title', sanitize_text_field($_POST['slide_title']));
            }
            
            if (isset($_POST['slide_subtitle'])) {
                update_post_meta($post_id, '_slide_subtitle', sanitize_text_field($_POST['slide_subtitle']));
            }
            
            if (isset($_POST['button_text'])) {
                update_post_meta($post_id, '_button_text', sanitize_text_field($_POST['button_text']));
            }
            
            if (isset($_POST['button_action'])) {
                update_post_meta($post_id, '_button_action', sanitize_text_field($_POST['button_action']));
            }
            
            if (isset($_POST['slide_order'])) {
                update_post_meta($post_id, '_slide_order', intval($_POST['slide_order']));
            }
        }
        
        // Save event meta data
        if (isset($_POST['event_meta_box_nonce']) && wp_verify_nonce($_POST['event_meta_box_nonce'], 'event_meta_box')) {
            if (isset($_POST['event_date'])) {
                update_post_meta($post_id, '_event_date', sanitize_text_field($_POST['event_date']));
            }
            
            if (isset($_POST['event_time'])) {
                update_post_meta($post_id, '_event_time', sanitize_text_field($_POST['event_time']));
            }
            
            if (isset($_POST['event_location'])) {
                update_post_meta($post_id, '_event_location', sanitize_text_field($_POST['event_location']));
            }
        }
        
        // Save gallery meta data
        if (isset($_POST['gallery_meta_box_nonce']) && wp_verify_nonce($_POST['gallery_meta_box_nonce'], 'gallery_meta_box')) {
            if (isset($_POST['gallery_images']) && is_array($_POST['gallery_images'])) {
                $gallery_images = array_map('intval', $_POST['gallery_images']);
                update_post_meta($post_id, '_gallery_images', $gallery_images);
            } else {
                delete_post_meta($post_id, '_gallery_images');
            }
        }
        
        // Save house meta data
        if (isset($_POST['house_meta_box_nonce']) && wp_verify_nonce($_POST['house_meta_box_nonce'], 'house_meta_box')) {
            if (isset($_POST['house_address'])) {
                update_post_meta($post_id, '_house_address', sanitize_textarea_field($_POST['house_address']));
            }
            
            if (isset($_POST['house_phone'])) {
                update_post_meta($post_id, '_house_phone', sanitize_text_field($_POST['house_phone']));
            }
            
            if (isset($_POST['house_email'])) {
                update_post_meta($post_id, '_house_email', sanitize_email($_POST['house_email']));
            }
            
            if (isset($_POST['rector_name'])) {
                update_post_meta($post_id, '_rector_name', sanitize_text_field($_POST['rector_name']));
            }
        }
    }
    
    /**
     * Register custom fields in REST API
     */
    public function register_rest_fields() {
        // Register birthday fields
        register_rest_field('birthdays', 'acf', array(
            'get_callback' => array($this, 'get_birthday_meta'),
            'schema' => null,
        ));
        
        // Register circular fields
        register_rest_field('circulars', 'acf', array(
            'get_callback' => array($this, 'get_circular_meta'),
            'schema' => null,
        ));
        
        // Register hero slider fields
        register_rest_field('hero_sliders', 'acf', array(
            'get_callback' => array($this, 'get_hero_slider_meta'),
            'schema' => null,
        ));
        
        // Register about province fields
        register_rest_field('about_province', 'acf', array(
            'get_callback' => array($this, 'get_about_province_meta'),
            'schema' => null,
        ));
        
        // Register event fields
        register_rest_field('upcoming_events', 'acf', array(
            'get_callback' => array($this, 'get_event_meta'),
            'schema' => null,
        ));
        
        // Register gallery fields
        register_rest_field('gallery', 'acf', array(
            'get_callback' => array($this, 'get_gallery_meta'),
            'schema' => null,
        ));
        
        // Register house fields
        register_rest_field('houses', 'acf', array(
            'get_callback' => array($this, 'get_house_meta'),
            'schema' => null,
        ));
    }
    
    /**
     * Get birthday meta for REST API
     */
    public function get_birthday_meta($object) {
        $post_id = $object['id'];
        
        $birthday_date = get_post_meta($post_id, '_birthday_date', true);
        
        // Format date nicely
        $formatted_date = '';
        if (!empty($birthday_date)) {
            $date = new DateTime($birthday_date);
            $formatted_date = $date->format('j F'); // e.g., "20 January"
        }
        
        return array(
            'birthday_date' => $formatted_date,
            'birthday_message' => get_post_meta($post_id, '_birthday_message', true),
            'designation' => get_post_meta($post_id, '_designation', true),
        );
    }
    
    /**
     * Get circular meta for REST API
     */
    public function get_circular_meta($object) {
        $post_id = $object['id'];
        
        return array(
            'has_attachment' => get_post_meta($post_id, '_has_attachment', true) === '1',
            'attachment_type' => get_post_meta($post_id, '_attachment_type', true),
            'attachment_url' => get_post_meta($post_id, '_attachment_url', true),
            'attachment_name' => get_post_meta($post_id, '_attachment_name', true),
        );
    }
    
    /**
     * Get hero slider meta for REST API
     */
    public function get_hero_slider_meta($object) {
        $post_id = $object['id'];
        
        // Get featured image URL directly (bypasses REST API restrictions)
        $featured_image_url = '';
        $featured_media_id = get_post_thumbnail_id($post_id);
        if ($featured_media_id) {
            $image_url = wp_get_attachment_image_src($featured_media_id, 'full');
            if ($image_url) {
                $featured_image_url = $image_url[0];
            }
        }
        
        return array(
            'slide_title' => get_post_meta($post_id, '_slide_title', true),
            'slide_subtitle' => get_post_meta($post_id, '_slide_subtitle', true),
            'button_text' => get_post_meta($post_id, '_button_text', true) ?: 'Learn More',
            'button_action' => get_post_meta($post_id, '_button_action', true) ?: '',
            'slide_order' => intval(get_post_meta($post_id, '_slide_order', true)),
            'featured_image_url' => $featured_image_url, // Direct image URL!
        );
    }
    
    /**
     * Get about province meta for REST API
     */
    public function get_about_province_meta($object) {
        $post_id = $object['id'];
        
        // Get featured image URL directly
        $featured_image_url = '';
        $featured_media_id = get_post_thumbnail_id($post_id);
        if ($featured_media_id) {
            $image_url = wp_get_attachment_image_src($featured_media_id, 'full');
            if ($image_url) {
                $featured_image_url = $image_url[0];
            }
        }
        
        return array(
            'featured_image_url' => $featured_image_url,
        );
    }
    
    /**
     * Get event meta for REST API
     */
    public function get_event_meta($object) {
        $post_id = $object['id'];
        
        // Get featured image URL directly
        $featured_image_url = '';
        $featured_media_id = get_post_thumbnail_id($post_id);
        if ($featured_media_id) {
            $image_url = wp_get_attachment_image_src($featured_media_id, 'full');
            if ($image_url) {
                $featured_image_url = $image_url[0];
            }
        }
        
        return array(
            'event_date' => get_post_meta($post_id, '_event_date', true),
            'event_time' => get_post_meta($post_id, '_event_time', true),
            'event_location' => get_post_meta($post_id, '_event_location', true),
            'featured_image_url' => $featured_image_url,
        );
    }
    
    /**
     * Get gallery meta for REST API
     */
    public function get_gallery_meta($object) {
        $post_id = $object['id'];
        
        // Get featured image URL (album cover)
        $featured_image_url = '';
        $featured_media_id = get_post_thumbnail_id($post_id);
        if ($featured_media_id) {
            $image_url = wp_get_attachment_image_src($featured_media_id, 'full');
            if ($image_url) {
                $featured_image_url = $image_url[0];
            }
        }
        
        // Get gallery images
        $gallery_images = get_post_meta($post_id, '_gallery_images', true);
        $image_urls = array();
        
        if (is_array($gallery_images)) {
            foreach ($gallery_images as $image_id) {
                $image_url = wp_get_attachment_image_src($image_id, 'full');
                if ($image_url) {
                    $image_urls[] = $image_url[0];
                }
            }
        }
        
        return array(
            'featured_image_url' => $featured_image_url,
            'gallery_images' => $image_urls,
        );
    }
    
    /**
     * Get house meta for REST API
     */
    public function get_house_meta($object) {
        $post_id = $object['id'];
        
        // Get featured image URL
        $featured_image_url = '';
        $featured_media_id = get_post_thumbnail_id($post_id);
        if ($featured_media_id) {
            $image_url = wp_get_attachment_image_src($featured_media_id, 'full');
            if ($image_url) {
                $featured_image_url = $image_url[0];
            }
        }
        
        return array(
            'house_address' => get_post_meta($post_id, '_house_address', true),
            'house_phone' => get_post_meta($post_id, '_house_phone', true),
            'house_email' => get_post_meta($post_id, '_house_email', true),
            'rector_name' => get_post_meta($post_id, '_rector_name', true),
            'featured_image_url' => $featured_image_url,
        );
    }
    
    /**
     * Add admin menu
     */
    public function add_admin_menu() {
        add_menu_page(
            __('Mobile App', 'salesian-province-api'),
            __('Mobile App', 'salesian-province-api'),
            'manage_options',
            'salesian-province-api',
            array($this, 'render_admin_page'),
            'dashicons-smartphone',
            3
        );
    }
    
    /**
     * Render admin page
     */
    public function render_admin_page() {
        ?>
        <div class="wrap">
            <h1><?php _e('Salesian Province Mobile App', 'salesian-province-api'); ?></h1>
            
            <div class="card">
                <h2><?php _e('📱 Welcome!', 'salesian-province-api'); ?></h2>
                <p><?php _e('This plugin manages content for your Salesian Province mobile app.', 'salesian-province-api'); ?></p>
            </div>
            
            <div class="card">
                <h2><?php _e('🎂 Managing Birthdays', 'salesian-province-api'); ?></h2>
                <ol>
                    <li><?php _e('Go to <strong>Birthdays → Add New</strong>', 'salesian-province-api'); ?></li>
                    <li><?php _e('Enter the person\'s <strong>full name</strong> as the title', 'salesian-province-api'); ?></li>
                    <li><?php _e('Upload their <strong>photo</strong> as the Featured Image', 'salesian-province-api'); ?></li>
                    <li><?php _e('Fill in the <strong>Birthday Details</strong> (date, designation, message)', 'salesian-province-api'); ?></li>
                    <li><?php _e('Click <strong>Publish</strong>', 'salesian-province-api'); ?></li>
                </ol>
                <p>
                    <a href="<?php echo admin_url('post-new.php?post_type=birthdays'); ?>" class="button button-primary">
                        <?php _e('Add New Birthday', 'salesian-province-api'); ?>
                    </a>
                    <a href="<?php echo admin_url('edit.php?post_type=birthdays'); ?>" class="button">
                        <?php _e('View All Birthdays', 'salesian-province-api'); ?>
                    </a>
                </p>
            </div>
            
            <div class="card">
                <h2><?php _e('📢 Managing Circulars/Notifications', 'salesian-province-api'); ?></h2>
                <ol>
                    <li><?php _e('Go to <strong>Circulars → Add New</strong>', 'salesian-province-api'); ?></li>
                    <li><?php _e('Enter the <strong>title</strong> of the circular', 'salesian-province-api'); ?></li>
                    <li><?php _e('Write the <strong>full content</strong> in the editor', 'salesian-province-api'); ?></li>
                    <li><?php _e('Optionally add a <strong>Featured Image</strong>', 'salesian-province-api'); ?></li>
                    <li><?php _e('In <strong>Circular Details</strong>, check if it has an attachment', 'salesian-province-api'); ?></li>
                    <li><?php _e('If yes, upload the PDF/image or paste a link', 'salesian-province-api'); ?></li>
                    <li><?php _e('Click <strong>Publish</strong>', 'salesian-province-api'); ?></li>
                </ol>
                <p>
                    <a href="<?php echo admin_url('post-new.php?post_type=circulars'); ?>" class="button button-primary">
                        <?php _e('Add New Circular', 'salesian-province-api'); ?>
                    </a>
                    <a href="<?php echo admin_url('edit.php?post_type=circulars'); ?>" class="button">
                        <?php _e('View All Circulars', 'salesian-province-api'); ?>
                    </a>
                </p>
            </div>
            
            <div class="card">
                <h2><?php _e('🖼️ Managing Hero Carousel', 'salesian-province-api'); ?></h2>
                <p><?php _e('The Hero Carousel is the large image banner at the top of the home screen.', 'salesian-province-api'); ?></p>
                <ol>
                    <li><?php _e('Go to <strong>Hero Carousel → Add New</strong>', 'salesian-province-api'); ?></li>
                    <li><?php _e('Enter a <strong>reference name</strong> as the title (e.g., "Home Slide 1")', 'salesian-province-api'); ?></li>
                    <li><?php _e('Upload a <strong>hero image</strong> (1920x1080) as the Featured Image', 'salesian-province-api'); ?></li>
                    <li><?php _e('Fill in <strong>Hero Slide Details</strong>:', 'salesian-province-api'); ?></li>
                    <ul>
                        <li><?php _e('Slide Title (main heading)', 'salesian-province-api'); ?></li>
                        <li><?php _e('Slide Subtitle (secondary text)', 'salesian-province-api'); ?></li>
                        <li><?php _e('Button Text (e.g., "Learn More")', 'salesian-province-api'); ?></li>
                        <li><?php _e('Button Action (where it navigates)', 'salesian-province-api'); ?></li>
                        <li><?php _e('Display Order (0, 1, 2, etc.)', 'salesian-province-api'); ?></li>
                    </ul>
                    <li><?php _e('Click <strong>Publish</strong>', 'salesian-province-api'); ?></li>
                </ol>
                <p>
                    <a href="<?php echo admin_url('post-new.php?post_type=hero_sliders'); ?>" class="button button-primary">
                        <?php _e('Add New Hero Slide', 'salesian-province-api'); ?>
                    </a>
                    <a href="<?php echo admin_url('edit.php?post_type=hero_sliders'); ?>" class="button">
                        <?php _e('View All Hero Slides', 'salesian-province-api'); ?>
                    </a>
                </p>
            </div>
            
            <div class="card">
                <h2><?php _e('📰 Managing News', 'salesian-province-api'); ?></h2>
                <p><?php _e('Continue using <strong>Posts</strong> as usual for news articles. The app automatically fetches all published posts.', 'salesian-province-api'); ?></p>
                <p>
                    <a href="<?php echo admin_url('post-new.php'); ?>" class="button button-primary">
                        <?php _e('Add New Post', 'salesian-province-api'); ?>
                    </a>
                    <a href="<?php echo admin_url('edit.php'); ?>" class="button">
                        <?php _e('View All Posts', 'salesian-province-api'); ?>
                    </a>
                </p>
            </div>
            
            <div class="card">
                <h2><?php _e('🔗 API Endpoints', 'salesian-province-api'); ?></h2>
                <p><?php _e('Your mobile app uses these REST API endpoints:', 'salesian-province-api'); ?></p>
                <ul>
                    <li><strong><?php _e('Posts (News):', 'salesian-province-api'); ?></strong> <code><?php echo rest_url('wp/v2/posts'); ?></code></li>
                    <li><strong><?php _e('Birthdays:', 'salesian-province-api'); ?></strong> <code><?php echo rest_url('wp/v2/birthdays'); ?></code></li>
                    <li><strong><?php _e('Circulars:', 'salesian-province-api'); ?></strong> <code><?php echo rest_url('wp/v2/circulars'); ?></code></li>
                    <li><strong><?php _e('Hero Carousel:', 'salesian-province-api'); ?></strong> <code><?php echo rest_url('wp/v2/hero_sliders'); ?></code></li>
                    <li><strong><?php _e('Province News:', 'salesian-province-api'); ?></strong> <code><?php echo rest_url('wp/v2/province_news'); ?></code></li>
                    <li><strong><?php _e('Province House:', 'salesian-province-api'); ?></strong> <code><?php echo rest_url('wp/v2/province_house'); ?></code></li>
                    <li><strong><?php _e('Photo Albums:', 'salesian-province-api'); ?></strong> <code><?php echo rest_url('wp/v2/province_photo_album'); ?></code></li>
                </ul>
                <p>
                    <a href="<?php echo rest_url('wp/v2/birthdays'); ?>" class="button" target="_blank">
                        <?php _e('Test Birthdays API', 'salesian-province-api'); ?>
                    </a>
                    <a href="<?php echo rest_url('wp/v2/province_photo_album'); ?>" class="button" target="_blank">
                        <?php _e('Test Photo Albums API', 'salesian-province-api'); ?>
                    </a>
                </p>
            </div>
            
            <div class="card">
                <h2><?php _e('✅ Quick Checklist', 'salesian-province-api'); ?></h2>
                <p><?php _e('For content to appear in the mobile app:', 'salesian-province-api'); ?></p>
                <ul style="list-style-type: none;">
                    <li>☑️ <?php _e('Content must be <strong>Published</strong> (not draft)', 'salesian-province-api'); ?></li>
                    <li>☑️ <?php _e('Birthdays need a <strong>Featured Image</strong> (photo)', 'salesian-province-api'); ?></li>
                    <li>☑️ <?php _e('Posts should have <strong>Featured Images</strong> for best display', 'salesian-province-api'); ?></li>
                    <li>☑️ <?php _e('All custom fields should be filled in', 'salesian-province-api'); ?></li>
                </ul>
            </div>
            
            <div class="card">
                <h2><?php _e('💡 Tips', 'salesian-province-api'); ?></h2>
                <ul>
                    <li><?php _e('Use high-quality images for Featured Images', 'salesian-province-api'); ?></li>
                    <li><?php _e('Keep birthday messages short and meaningful', 'salesian-province-api'); ?></li>
                    <li><?php _e('For circulars with PDFs, upload them to <strong>Media Library</strong> first', 'salesian-province-api'); ?></li>
                    <li><?php _e('Test API endpoints by clicking the buttons above', 'salesian-province-api'); ?></li>
                    <li><?php _e('The mobile app refreshes content when users pull down', 'salesian-province-api'); ?></li>
                </ul>
            </div>
            
            <div class="card" style="background: #f0f6fc; border-left: 4px solid #0073aa;">
                <h2><?php _e('📱 App Status', 'salesian-province-api'); ?></h2>
                <?php
                $birthdays_count = wp_count_posts('birthdays')->publish;
                $circulars_count = wp_count_posts('circulars')->publish;
                $posts_count = wp_count_posts('post')->publish;
                ?>
                <p><strong><?php _e('Published Content:', 'salesian-province-api'); ?></strong></p>
                <ul>
                    <li><?php printf(__('📰 Posts (News): %d', 'salesian-province-api'), $posts_count); ?></li>
                    <li><?php printf(__('🎂 Birthdays: %d', 'salesian-province-api'), $birthdays_count); ?></li>
                    <li><?php printf(__('📢 Circulars: %d', 'salesian-province-api'), $circulars_count); ?></li>
                </ul>
                <?php if ($birthdays_count === 0 || $circulars_count === 0): ?>
                    <div class="notice notice-warning inline">
                        <p><?php _e('⚠️ Add some content to see it in the mobile app!', 'salesian-province-api'); ?></p>
                    </div>
                <?php endif; ?>
            </div>
        </div>
        
        <style>
            .card {
                max-width: 800px;
                margin-bottom: 20px;
            }
            .card h2 {
                margin-top: 0;
            }
            .card ul, .card ol {
                line-height: 1.8;
            }
            .card code {
                background: #f1f1f1;
                padding: 2px 6px;
                border-radius: 3px;
            }
        </style>
        <?php
    }
    
    /**
     * Enqueue admin styles
     */
    public function enqueue_admin_styles($hook) {
        global $post_type;
        
        if (in_array($post_type, array('birthdays', 'circulars'))) {
            wp_enqueue_media();
        }
        
        wp_add_inline_style('wp-admin', '
            .salesian-meta-box label {
                font-weight: 500;
            }
            .salesian-meta-box input[type="text"],
            .salesian-meta-box input[type="url"],
            .salesian-meta-box input[type="date"],
            .salesian-meta-box select,
            .salesian-meta-box textarea {
                padding: 8px;
                border: 1px solid #ddd;
                border-radius: 4px;
            }
            .salesian-meta-box .notice {
                margin: 15px 0 0 0;
                padding: 10px;
            }
        ');
    }
}

// Initialize the plugin
new Salesian_Province_API();

/**
 * Activation hook
 */
register_activation_hook(__FILE__, 'salesian_province_api_activate');
function salesian_province_api_activate() {
    // Initialize the plugin to register post types
    $plugin = new Salesian_Province_API();
    $plugin->register_post_types();
    
    // Flush rewrite rules
    flush_rewrite_rules();
}

/**
 * Deactivation hook
 */
register_deactivation_hook(__FILE__, 'salesian_province_api_deactivate');
function salesian_province_api_deactivate() {
    // Flush rewrite rules
    flush_rewrite_rules();
}

// ============================================================================
// EXTERNAL INTEGRATIONS
// ============================================================================

// ============================================
// PUSH NOTIFICATIONS INTEGRATION
// ============================================
require_once plugin_dir_path(__FILE__) . 'push-notifications-integration.php';

// Debug: Log every time a birthday is published
add_action('publish_birthdays', 'sp_debug_birthday_publish', 5, 2);
function sp_debug_birthday_publish($post_id, $post) {
    error_log("========================================");
    error_log("🎂 BIRTHDAY PUBLISHED!");
    error_log("Post ID: " . $post_id);
    error_log("Post Title: " . get_the_title($post_id));
    error_log("Post Name: " . $post->post_name);
    error_log("Already sent? " . (get_post_meta($post_id, '_notification_sent', true) ? 'YES' : 'NO'));
    error_log("========================================");
}

// ============================================
// PROVINCE NEWS INTEGRATION
// ============================================

/**
 * Enable REST API for existing province_news post type
 */
add_filter('register_post_type_args', 'sp_enable_province_news_rest', 10, 2);
function sp_enable_province_news_rest($args, $post_type) {
    if ($post_type === 'province_news') {
        $args['show_in_rest'] = true;
        $args['rest_base'] = 'province_news';
        error_log("✅ Province News REST API enabled");
    }
    return $args;
}

/**
 * Add featured image to REST API response for province_news
 */
add_action('rest_api_init', 'sp_add_province_news_rest_fields');
function sp_add_province_news_rest_fields() {
    register_rest_field('province_news', 'acf', [
        'get_callback' => 'sp_get_province_news_meta',
        'schema' => null,
    ]);
}

function sp_get_province_news_meta($object) {
    $post_id = $object['id'];
    
    $featured_image_url = null;
    if (has_post_thumbnail($post_id)) {
        $featured_image_url = get_the_post_thumbnail_url($post_id, 'large');
    }
    
    return [
        'featured_image_url' => $featured_image_url,
    ];
}

/**
 * Send push notification when province_news is published
 */
add_action('publish_province_news', 'sp_send_province_news_notification', 10, 2);
function sp_send_province_news_notification($post_id, $post) {
    // Prevent duplicate notifications
    if (get_post_meta($post_id, '_notification_sent', true)) {
        error_log("⚠️ Province news notification already sent, skipping");
        return;
    }
    
    // Only for province_news post type
    if ($post->post_type !== 'province_news') {
        return;
    }
    
    error_log("📰 Sending province news notification for: " . get_the_title($post_id));
    
    $title = get_the_title($post_id);
    $excerpt = wp_trim_words(get_the_excerpt($post_id), 20);
    
    $notification_title = '📰 Latest News';
    $notification_body = $title;
    
    $data = [
        'post_id' => (string)$post_id,
        'post_type' => 'province_news',
        'title' => $title,
        'excerpt' => $excerpt,
        'url' => get_permalink($post_id),
    ];
    
    if (function_exists('sp_send_fcm_notification')) {
        $success = sp_send_fcm_notification('news', $notification_title, $notification_body, $data);
        
        if ($success) {
            error_log("✅ Province news notification sent!");
            sp_send_fcm_notification('all_users', $notification_title, $notification_body, $data);
            update_post_meta($post_id, '_notification_sent', time());
        }
    }
}

// ============================================
// PROVINCE HOUSE INTEGRATION
// ============================================

/**
 * Enable REST API for existing province_house custom post type
 */
add_filter('register_post_type_args', 'sp_enable_province_house_rest', 10, 2);
function sp_enable_province_house_rest($args, $post_type) {
    if ($post_type === 'province_house') {
        $args['show_in_rest'] = true;
        $args['rest_base'] = 'province_house';
        $args['rest_controller_class'] = 'WP_REST_Posts_Controller';
        error_log("✅ Province House REST API enabled");
    }
    return $args;
}

/**
 * Register ACF fields to REST API for province_house
 */
add_action('rest_api_init', 'sp_register_province_house_rest_fields');
function sp_register_province_house_rest_fields() {
    register_rest_field('province_house', 'acf', array(
        'get_callback' => 'sp_get_province_house_acf',
        'schema' => null,
    ));
    
    register_rest_field('province_house', 'featured_image_url', array(
        'get_callback' => 'sp_get_province_house_featured_image',
        'schema' => array(
            'description' => 'Featured image URL',
            'type' => 'string',
        ),
    ));
    
    error_log("✅ Province House REST fields registered");
}

function sp_get_province_house_acf($object, $field_name, $request) {
    $post_id = $object['id'];
    $acf_data = function_exists('get_fields') ? get_fields($post_id) : array();
    
    if (!$acf_data) {
        $acf_data = array();
    }
    
    $featured_image_id = get_post_thumbnail_id($post_id);
    if ($featured_image_id) {
        $image_url = wp_get_attachment_image_url($featured_image_id, 'large');
        $acf_data['featured_image_url'] = $image_url ? $image_url : '';
    } else {
        $acf_data['featured_image_url'] = '';
    }
    
    if (empty($acf_data)) {
        $acf_data = array(
            'house_address' => get_post_meta($post_id, 'house_address', true),
            'rector_name' => get_post_meta($post_id, 'rector_name', true),
            'phone' => get_post_meta($post_id, 'phone', true),
            'email' => get_post_meta($post_id, 'email', true),
            'featured_image_url' => $featured_image_id ? wp_get_attachment_image_url($featured_image_id, 'large') : '',
        );
    }
    
    return $acf_data;
}

function sp_get_province_house_featured_image($object, $field_name, $request) {
    $post_id = $object['id'];
    $featured_image_id = get_post_thumbnail_id($post_id);
    
    if ($featured_image_id) {
        $image_url = wp_get_attachment_image_url($featured_image_id, 'large');
        return $image_url ? $image_url : '';
    }
    
    return '';
}

add_action('admin_notices', 'sp_province_house_rest_api_notice');
function sp_province_house_rest_api_notice() {
    $screen = get_current_screen();
    
    if ($screen && $screen->post_type === 'province_house') {
        $rest_url = rest_url('wp/v2/province_house');
        echo '<div class="notice notice-success">';
        echo '<p><strong>✅ REST API Enabled:</strong> Houses are accessible at: ';
        echo '<a href="' . esc_url($rest_url) . '" target="_blank">' . esc_html($rest_url) . '</a></p>';
        echo '</div>';
    }
}

// ============================================
// PROVINCE PHOTO ALBUM INTEGRATION
// ============================================

/**
 * Enable REST API for existing province_photo_album custom post type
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
 * Register REST fields for province_photo_album
 */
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
    
    // Add featured image URL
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
