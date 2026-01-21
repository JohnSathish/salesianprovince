<?php
/**
 * IMPROVED Push Notifications - More Reliable Version
 * 
 * CHANGES FROM PREVIOUS VERSION:
 * 1. Better error logging with timestamps
 * 2. Separate tracking for each topic to prevent false "already sent"
 * 3. Option to force resend for testing (via query parameter ?resend_notification=1)
 * 4. Better status tracking in admin
 * 5. Detailed debug logs for troubleshooting
 */

/**
 * Hook: Send notification when Birthday is published (IMPROVED)
 */
add_action('publish_birthdays', 'sp_send_birthday_notification_improved', 10, 2);
function sp_send_birthday_notification_improved($post_id, $post) {
    error_log("========== BIRTHDAY NOTIFICATION START ==========");
    error_log("Post ID: $post_id");
    error_log("Post Title: " . get_the_title($post_id));
    error_log("Post Status: " . $post->post_status);
    error_log("Time: " . current_time('mysql'));
    
    // Check if force resend
    $force_resend = isset($_GET['resend_notification']) && $_GET['resend_notification'] == '1';
    
    // Check if already sent (unless force resend)
    $last_sent = get_post_meta($post_id, '_birthday_notification_sent', true);
    if ($last_sent && !$force_resend) {
        error_log("⚠️ Birthday notification already sent at: " . date('Y-m-d H:i:s', $last_sent));
        error_log("========== BIRTHDAY NOTIFICATION END (SKIPPED) ==========");
        return;
    }
    
    $title = get_the_title($post_id);
    $date = get_post_meta($post_id, '_birthday_date', true);
    
    error_log("Birthday Date: " . ($date ?: 'Not set'));
    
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
        'sent_at' => current_time('mysql'),
    ];
    
    error_log("📤 Sending to 'birthdays' topic...");
    $success_birthdays = sp_send_fcm_notification('birthdays', $notification_title, $notification_body, $data);
    error_log("Result (birthdays topic): " . ($success_birthdays ? '✅ SUCCESS' : '❌ FAILED'));
    
    error_log("📤 Sending to 'all_users' topic...");
    $success_all = sp_send_fcm_notification('all_users', $notification_title, $notification_body, $data);
    error_log("Result (all_users topic): " . ($success_all ? '✅ SUCCESS' : '❌ FAILED'));
    
    // Mark as sent if at least one succeeded
    if ($success_birthdays || $success_all) {
        update_post_meta($post_id, '_birthday_notification_sent', time());
        update_post_meta($post_id, '_birthday_notification_topics', json_encode([
            'birthdays' => $success_birthdays ? 'sent' : 'failed',
            'all_users' => $success_all ? 'sent' : 'failed',
        ]));
        error_log("✅ Notification tracking updated");
    } else {
        error_log("❌ ALL topics failed - not marking as sent");
    }
    
    error_log("========== BIRTHDAY NOTIFICATION END ==========");
}

/**
 * Hook: Send notification when News (province_news) is published (IMPROVED)
 */
add_action('publish_province_news', 'sp_send_province_news_notification_improved', 10, 2);
function sp_send_province_news_notification_improved($post_id, $post) {
    error_log("========== PROVINCE NEWS NOTIFICATION START ==========");
    error_log("Post ID: $post_id");
    error_log("Post Title: " . get_the_title($post_id));
    error_log("Post Type: " . $post->post_type);
    error_log("Time: " . current_time('mysql'));
    
    // Check if force resend
    $force_resend = isset($_GET['resend_notification']) && $_GET['resend_notification'] == '1';
    
    // Check if already sent (unless force resend)
    $last_sent = get_post_meta($post_id, '_province_news_notification_sent', true);
    if ($last_sent && !$force_resend) {
        error_log("⚠️ Province news notification already sent at: " . date('Y-m-d H:i:s', $last_sent));
        error_log("========== PROVINCE NEWS NOTIFICATION END (SKIPPED) ==========");
        return;
    }
    
    $title = get_the_title($post_id);
    $excerpt = wp_trim_words(get_the_excerpt($post_id), 20);
    
    error_log("Excerpt: " . $excerpt);
    
    $notification_title = '📰 New News Published';
    $notification_body = $title;
    
    $data = [
        'post_id' => (string)$post_id,
        'post_type' => 'province_news',
        'title' => $title,
        'excerpt' => $excerpt,
        'url' => get_permalink($post_id),
        'sent_at' => current_time('mysql'),
    ];
    
    error_log("📤 Sending to 'news' topic...");
    $success_news = sp_send_fcm_notification('news', $notification_title, $notification_body, $data);
    error_log("Result (news topic): " . ($success_news ? '✅ SUCCESS' : '❌ FAILED'));
    
    error_log("📤 Sending to 'all_users' topic...");
    $success_all = sp_send_fcm_notification('all_users', $notification_title, $notification_body, $data);
    error_log("Result (all_users topic): " . ($success_all ? '✅ SUCCESS' : '❌ FAILED'));
    
    // Mark as sent if at least one succeeded
    if ($success_news || $success_all) {
        update_post_meta($post_id, '_province_news_notification_sent', time());
        update_post_meta($post_id, '_province_news_notification_topics', json_encode([
            'news' => $success_news ? 'sent' : 'failed',
            'all_users' => $success_all ? 'sent' : 'failed',
        ]));
        error_log("✅ Notification tracking updated");
    } else {
        error_log("❌ ALL topics failed - not marking as sent");
    }
    
    error_log("========== PROVINCE NEWS NOTIFICATION END ==========");
}

/**
 * Hook: Send notification when Circular is published (IMPROVED)
 */
add_action('publish_circulars', 'sp_send_circular_notification_improved', 10, 2);
function sp_send_circular_notification_improved($post_id, $post) {
    error_log("========== CIRCULAR NOTIFICATION START ==========");
    error_log("Post ID: $post_id");
    error_log("Post Title: " . get_the_title($post_id));
    error_log("Time: " . current_time('mysql'));
    
    // Check if force resend
    $force_resend = isset($_GET['resend_notification']) && $_GET['resend_notification'] == '1';
    
    // Check if already sent (unless force resend)
    $last_sent = get_post_meta($post_id, '_circular_notification_sent', true);
    if ($last_sent && !$force_resend) {
        error_log("⚠️ Circular notification already sent at: " . date('Y-m-d H:i:s', $last_sent));
        error_log("========== CIRCULAR NOTIFICATION END (SKIPPED) ==========");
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
    
    error_log("Has Attachment: " . ($has_attachment ? 'Yes' : 'No'));
    
    $data = [
        'post_id' => (string)$post_id,
        'post_type' => 'circulars',
        'title' => $title,
        'excerpt' => $excerpt,
        'has_attachment' => $has_attachment ? 'true' : 'false',
        'sent_at' => current_time('mysql'),
    ];
    
    error_log("📤 Sending to 'all_users' topic...");
    $success = sp_send_fcm_notification('all_users', $notification_title, $notification_body, $data);
    error_log("Result: " . ($success ? '✅ SUCCESS' : '❌ FAILED'));
    
    if ($success) {
        update_post_meta($post_id, '_circular_notification_sent', time());
        error_log("✅ Notification tracking updated");
    } else {
        error_log("❌ Failed - not marking as sent");
    }
    
    error_log("========== CIRCULAR NOTIFICATION END ==========");
}

/**
 * Add admin column to show notification status
 */
add_filter('manage_birthdays_posts_columns', 'sp_add_notification_column');
add_filter('manage_province_news_posts_columns', 'sp_add_notification_column');
add_filter('manage_circulars_posts_columns', 'sp_add_notification_column');
function sp_add_notification_column($columns) {
    $columns['notification_status'] = '📱 Notification';
    return $columns;
}

add_action('manage_birthdays_posts_custom_column', 'sp_show_notification_status', 10, 2);
add_action('manage_province_news_posts_custom_column', 'sp_show_notification_status', 10, 2);
add_action('manage_circulars_posts_custom_column', 'sp_show_notification_status', 10, 2);
function sp_show_notification_status($column, $post_id) {
    if ($column === 'notification_status') {
        $post_type = get_post_type($post_id);
        $meta_key = "_{$post_type}_notification_sent";
        if ($post_type === 'province_news') {
            $meta_key = '_province_news_notification_sent';
        }
        
        $sent_time = get_post_meta($post_id, $meta_key, true);
        
        if ($sent_time) {
            echo '<span style="color: green;">✓ Sent</span><br>';
            echo '<small>' . date('Y-m-d H:i', $sent_time) . '</small>';
        } else {
            echo '<span style="color: gray;">Not sent</span>';
        }
        
        // Add resend link
        $resend_url = add_query_arg([
            'post' => $post_id,
            'action' => 'edit',
            'resend_notification' => '1'
        ], admin_url('post.php'));
        echo '<br><a href="' . esc_url($resend_url) . '" style="color: #2271b1;">Resend</a>';
    }
}

/**
 * IMPORTANT INSTRUCTIONS FOR WORDPRESS ADMIN:
 * 
 * 1. REPLACE the old notification functions with these improved versions
 * 2. To test notifications:
 *    - Edit a Birthday/News/Circular post
 *    - Add ?resend_notification=1 to the URL
 *    - Click "Update" to resend the notification
 * 3. Check error logs: wp-content/debug.log
 * 4. In admin list, you'll see notification status and "Resend" link
 * 5. If notifications fail, check:
 *    - Firebase service account file exists
 *    - File permissions are correct (644)
 *    - Project ID matches your Firebase project
 *    - Users are subscribed to topics in the app
 */
?>
