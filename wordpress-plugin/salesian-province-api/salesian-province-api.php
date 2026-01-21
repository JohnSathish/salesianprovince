<?php
/**
 * Plugin Name: Salesian Province API
 * Plugin URI: https://donboscoguwahati.org
 * Description: Custom plugin for managing birthdays, circulars, and news for the Salesian Province mobile app. No third-party dependencies required!
 * Version: 1.0.0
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
    const VERSION = '1.0.0';
    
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
                </ul>
                <p>
                    <a href="<?php echo rest_url('wp/v2/birthdays'); ?>" class="button" target="_blank">
                        <?php _e('Test Birthdays API', 'salesian-province-api'); ?>
                    </a>
                    <a href="<?php echo rest_url('wp/v2/circulars'); ?>" class="button" target="_blank">
                        <?php _e('Test Circulars API', 'salesian-province-api'); ?>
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
