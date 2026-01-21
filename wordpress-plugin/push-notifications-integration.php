<?php
/**
 * Push Notifications Integration for Salesian Province App
 * 
 * This file adds automatic push notification functionality to the WordPress plugin.
 * When a Birthday or News post is published, it automatically sends push notifications
 * to all app users via Firebase Cloud Messaging (FCM) V1 API.
 * 
 * HOW TO USE:
 * 1. Add this code to your salesian-province-api.php plugin file
 *    (or merge these functions into the existing plugin)
 * 2. Upload your Firebase service account JSON file to wp-content/uploads/firebase-service-account.json
 * 3. Test by publishing a new Birthday or News post
 * 
 * @package Salesian_Province_API
 */

// Add these functions to your plugin or include this file

/**
 * Send push notification via FCM V1 API
 */
function sp_send_fcm_notification($topic, $title, $body, $data = []) {
    // Path to Firebase service account JSON file
    $service_account_path = WP_CONTENT_DIR . '/uploads/firebase-service-account.json';
    
    // Check if service account file exists
    if (!file_exists($service_account_path)) {
        error_log('Firebase service account file not found at: ' . $service_account_path);
        return false;
    }
    
    try {
        // Read service account credentials
        $service_account = json_decode(file_get_contents($service_account_path), true);
        
        if (!$service_account || !isset($service_account['project_id'])) {
            error_log('Invalid Firebase service account JSON');
            return false;
        }
        
        $project_id = $service_account['project_id'];
        
        // Get access token
        $access_token = sp_get_fcm_access_token($service_account);
        
        if (!$access_token) {
            error_log('Failed to get FCM access token');
            return false;
        }
        
        // Prepare FCM message
        $message = [
            'message' => [
                'topic' => $topic,
                'notification' => [
                    'title' => $title,
                    'body' => $body,
                ],
                'data' => array_merge([
                    'click_action' => 'FLUTTER_NOTIFICATION_CLICK',
                    'type' => 'announcement',
                    'timestamp' => current_time('mysql'),
                ], $data),
                'android' => [
                    'priority' => 'high',
                    'notification' => [
                        'sound' => 'default',
                        'click_action' => 'FLUTTER_NOTIFICATION_CLICK',
                    ],
                ],
                'apns' => [
                    'payload' => [
                        'aps' => [
                            'sound' => 'default',
                            'badge' => 1,
                        ],
                    ],
                ],
            ],
        ];
        
        // Send to FCM
        $url = "https://fcm.googleapis.com/v1/projects/{$project_id}/messages:send";
        
        $response = wp_remote_post($url, [
            'headers' => [
                'Authorization' => 'Bearer ' . $access_token,
                'Content-Type' => 'application/json',
            ],
            'body' => json_encode($message),
            'timeout' => 30,
        ]);
        
        if (is_wp_error($response)) {
            error_log('FCM request error: ' . $response->get_error_message());
            return false;
        }
        
        $response_code = wp_remote_retrieve_response_code($response);
        $response_body = wp_remote_retrieve_body($response);
        
        if ($response_code === 200) {
            error_log("✅ Push notification sent successfully to topic '{$topic}'");
            error_log("FCM Response: " . $response_body);
            return true;
        } else {
            error_log("❌ FCM request failed with code {$response_code}");
            error_log("Response: " . $response_body);
            return false;
        }
        
    } catch (Exception $e) {
        error_log('Error sending push notification: ' . $e->getMessage());
        return false;
    }
}

/**
 * Get FCM access token using service account
 */
function sp_get_fcm_access_token($service_account) {
    try {
        // Create JWT
        $now = time();
        $header = [
            'alg' => 'RS256',
            'typ' => 'JWT',
        ];
        
        $payload = [
            'iss' => $service_account['client_email'],
            'scope' => 'https://www.googleapis.com/auth/firebase.messaging',
            'aud' => 'https://oauth2.googleapis.com/token',
            'exp' => $now + 3600,
            'iat' => $now,
        ];
        
        $header_encoded = sp_base64url_encode(json_encode($header));
        $payload_encoded = sp_base64url_encode(json_encode($payload));
        
        $signature_input = $header_encoded . '.' . $payload_encoded;
        
        // Sign with private key
        $private_key = $service_account['private_key'];
        openssl_sign($signature_input, $signature, $private_key, OPENSSL_ALGO_SHA256);
        $signature_encoded = sp_base64url_encode($signature);
        
        $jwt = $signature_input . '.' . $signature_encoded;
        
        // Exchange JWT for access token
        $response = wp_remote_post('https://oauth2.googleapis.com/token', [
            'body' => [
                'grant_type' => 'urn:ietf:params:oauth:grant-type:jwt-bearer',
                'assertion' => $jwt,
            ],
            'timeout' => 30,
        ]);
        
        if (is_wp_error($response)) {
            error_log('OAuth2 request error: ' . $response->get_error_message());
            return false;
        }
        
        $response_body = json_decode(wp_remote_retrieve_body($response), true);
        
        if (isset($response_body['access_token'])) {
            return $response_body['access_token'];
        }
        
        error_log('Failed to get access token. Response: ' . print_r($response_body, true));
        return false;
        
    } catch (Exception $e) {
        error_log('Error getting access token: ' . $e->getMessage());
        return false;
    }
}

/**
 * Base64 URL encode
 */
function sp_base64url_encode($data) {
    return rtrim(strtr(base64_encode($data), '+/', '-_'), '=');
}

/**
 * Hook: Send notification when Birthday post is published
 */
add_action('publish_birthdays', 'sp_send_birthday_notification', 10, 2);
function sp_send_birthday_notification($post_id, $post) {
    // Prevent duplicate notifications
    if (get_post_meta($post_id, '_notification_sent', true)) {
        return;
    }
    
    $title = get_the_title($post_id);
    $date = get_post_meta($post_id, '_birthday_date', true);
    
    $notification_title = '🎉 Birthday Wishes';
    $notification_body = "Wishing {$title} a blessed birthday!";
    
    if ($date) {
        $notification_body .= " - {$date}";
    }
    
    $data = [
        'post_id' => (string)$post_id,
        'post_type' => 'birthdays',
        'title' => $title,
        'date' => $date ?: '',
    ];
    
    $success = sp_send_fcm_notification('birthdays', $notification_title, $notification_body, $data);
    
    if ($success) {
        // Also send to all_users topic
        sp_send_fcm_notification('all_users', $notification_title, $notification_body, $data);
        
        // Mark as sent
        update_post_meta($post_id, '_notification_sent', time());
    }
}

/**
 * Hook: Send notification when News post is published
 */
add_action('publish_post', 'sp_send_news_notification', 10, 2);
function sp_send_news_notification($post_id, $post) {
    // Prevent duplicate notifications
    if (get_post_meta($post_id, '_notification_sent', true)) {
        return;
    }
    
    // Only for regular posts (news)
    if ($post->post_type !== 'post') {
        return;
    }
    
    $title = get_the_title($post_id);
    $excerpt = wp_trim_words(get_the_excerpt($post_id), 20);
    
    $notification_title = '📰 New Article Published';
    $notification_body = $title;
    
    $data = [
        'post_id' => (string)$post_id,
        'post_type' => 'post',
        'title' => $title,
        'excerpt' => $excerpt,
        'url' => get_permalink($post_id),
    ];
    
    $success = sp_send_fcm_notification('news', $notification_title, $notification_body, $data);
    
    if ($success) {
        // Also send to all_users topic
        sp_send_fcm_notification('all_users', $notification_title, $notification_body, $data);
        
        // Mark as sent
        update_post_meta($post_id, '_notification_sent', time());
    }
}

/**
 * Hook: Send notification when Circular is published
 */
add_action('publish_circulars', 'sp_send_circular_notification', 10, 2);
function sp_send_circular_notification($post_id, $post) {
    // Prevent duplicate notifications
    if (get_post_meta($post_id, '_notification_sent', true)) {
        return;
    }
    
    $title = get_the_title($post_id);
    $excerpt = wp_trim_words(get_the_excerpt($post_id), 20);
    
    $notification_title = '📢 New Circular';
    $notification_body = $title;
    
    $has_attachment = get_post_meta($post_id, '_has_attachment', true);
    if ($has_attachment) {
        $notification_body .= ' (with attachment)';
    }
    
    $data = [
        'post_id' => (string)$post_id,
        'post_type' => 'circulars',
        'title' => $title,
        'excerpt' => $excerpt,
        'has_attachment' => $has_attachment ? 'true' : 'false',
    ];
    
    $success = sp_send_fcm_notification('all_users', $notification_title, $notification_body, $data);
    
    if ($success) {
        // Mark as sent
        update_post_meta($post_id, '_notification_sent', time());
    }
}

/**
 * Admin notice if Firebase service account is not configured
 */
add_action('admin_notices', 'sp_firebase_config_notice');
function sp_firebase_config_notice() {
    $service_account_path = WP_CONTENT_DIR . '/uploads/firebase-service-account.json';
    
    if (!file_exists($service_account_path)) {
        ?>
        <div class="notice notice-warning">
            <p>
                <strong>Salesian Province App:</strong> Firebase service account not configured. 
                Push notifications will not work. 
                <a href="https://console.firebase.google.com/" target="_blank">Upload your service account JSON</a> 
                to <code><?php echo esc_html($service_account_path); ?></code>
            </p>
        </div>
        <?php
    }
}

/**
 * Add test notification button in admin
 */
add_action('admin_menu', 'sp_add_notification_test_page');
function sp_add_notification_test_page() {
    add_submenu_page(
        'options-general.php',
        'Test Push Notifications',
        'Test Notifications',
        'manage_options',
        'sp-test-notifications',
        'sp_render_notification_test_page'
    );
}

function sp_render_notification_test_page() {
    if (isset($_POST['send_test_notification']) && check_admin_referer('sp_test_notification')) {
        $topic = sanitize_text_field($_POST['topic']);
        $title = sanitize_text_field($_POST['title']);
        $body = sanitize_textarea_field($_POST['body']);
        
        $success = sp_send_fcm_notification($topic, $title, $body);
        
        if ($success) {
            echo '<div class="notice notice-success"><p>✅ Test notification sent successfully!</p></div>';
        } else {
            echo '<div class="notice notice-error"><p>❌ Failed to send test notification. Check error logs.</p></div>';
        }
    }
    
    ?>
    <div class="wrap">
        <h1>Test Push Notifications</h1>
        <form method="post">
            <?php wp_nonce_field('sp_test_notification'); ?>
            <table class="form-table">
                <tr>
                    <th>Topic</th>
                    <td>
                        <select name="topic" required>
                            <option value="all_users">All Users</option>
                            <option value="birthdays">Birthdays</option>
                            <option value="news">News</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <th>Title</th>
                    <td><input type="text" name="title" value="Test Notification" class="regular-text" required></td>
                </tr>
                <tr>
                    <th>Message</th>
                    <td><textarea name="body" rows="4" class="large-text" required>This is a test notification from WordPress.</textarea></td>
                </tr>
            </table>
            <p class="submit">
                <input type="submit" name="send_test_notification" class="button button-primary" value="Send Test Notification">
            </p>
        </form>
        
        <hr>
        
        <h2>Configuration Status</h2>
        <?php
        $service_account_path = WP_CONTENT_DIR . '/uploads/firebase-service-account.json';
        if (file_exists($service_account_path)) {
            $service_account = json_decode(file_get_contents($service_account_path), true);
            if ($service_account && isset($service_account['project_id'])) {
                echo '<p>✅ Firebase service account configured</p>';
                echo '<p><strong>Project ID:</strong> ' . esc_html($service_account['project_id']) . '</p>';
                echo '<p><strong>Client Email:</strong> ' . esc_html($service_account['client_email']) . '</p>';
            } else {
                echo '<p>❌ Invalid service account JSON file</p>';
            }
        } else {
            echo '<p>❌ Firebase service account not found at: <code>' . esc_html($service_account_path) . '</code></p>';
            echo '<p>Upload your Firebase service account JSON file to this location.</p>';
        }
        ?>
    </div>
    <?php
}
?>
