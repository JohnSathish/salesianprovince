<?php
/**
 * Firebase Cloud Messaging V1 API Integration for WordPress
 * 
 * This code uses the modern FCM V1 API with Service Account authentication
 * Add this to your wordpress-plugin/salesian-province-api.php
 */

/**
 * Send push notification using FCM V1 API
 * 
 * @param string $title Notification title
 * @param string $body Notification body
 * @param string $topic FCM topic (e.g., 'birthdays', 'news', 'all_users')
 * @param array $data Additional data payload
 * @return bool|string Response or false on failure
 */
function send_fcm_v1_notification($title, $body, $topic, $data = array()) {
    // IMPORTANT: Replace with your actual service account JSON key data
    // Download from: Firebase Console -> Project Settings -> Service Accounts -> Generate new private key
    $serviceAccountKey = array(
        "type" => "service_account",
        "project_id" => "salesian-province-app-ing",
        "private_key_id" => "YOUR_PRIVATE_KEY_ID",
        "private_key" => "-----BEGIN PRIVATE KEY-----\nYOUR_PRIVATE_KEY_HERE\n-----END PRIVATE KEY-----\n",
        "client_email" => "firebase-adminsdk-xxxxx@salesian-province-app-ing.iam.gserviceaccount.com",
        "client_id" => "YOUR_CLIENT_ID",
        "auth_uri" => "https://accounts.google.com/o/oauth2/auth",
        "token_uri" => "https://oauth2.googleapis.com/token",
        "auth_provider_x509_cert_url" => "https://www.googleapis.com/oauth2/v1/certs",
        "client_x509_cert_url" => "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-xxxxx%40salesian-province-app-ing.iam.gserviceaccount.com"
    );
    
    // Get OAuth 2.0 Access Token
    $accessToken = get_fcm_access_token($serviceAccountKey);
    
    if (!$accessToken) {
        error_log('Failed to get FCM access token');
        return false;
    }
    
    // Prepare FCM V1 message
    $message = array(
        'message' => array(
            'topic' => $topic,
            'notification' => array(
                'title' => $title,
                'body' => $body,
            ),
            'data' => $data,
            'android' => array(
                'priority' => 'high',
                'notification' => array(
                    'sound' => 'default',
                    'click_action' => 'FLUTTER_NOTIFICATION_CLICK',
                ),
            ),
        ),
    );
    
    // Send to FCM V1 API
    $projectId = $serviceAccountKey['project_id'];
    $url = "https://fcm.googleapis.com/v1/projects/{$projectId}/messages:send";
    
    $headers = array(
        'Authorization: Bearer ' . $accessToken,
        'Content-Type: application/json',
    );
    
    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, $url);
    curl_setopt($ch, CURLOPT_POST, true);
    curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($message));
    
    $result = curl_exec($ch);
    $httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
    curl_close($ch);
    
    if ($httpCode === 200) {
        error_log('FCM notification sent successfully: ' . $result);
        return $result;
    } else {
        error_log('FCM notification failed: ' . $result);
        return false;
    }
}

/**
 * Get OAuth 2.0 access token from service account
 */
function get_fcm_access_token($serviceAccountKey) {
    // Create JWT
    $header = array(
        'alg' => 'RS256',
        'typ' => 'JWT',
    );
    
    $now = time();
    $claim = array(
        'iss' => $serviceAccountKey['client_email'],
        'scope' => 'https://www.googleapis.com/auth/firebase.messaging',
        'aud' => 'https://oauth2.googleapis.com/token',
        'exp' => $now + 3600,
        'iat' => $now,
    );
    
    $headerEncoded = base64url_encode(json_encode($header));
    $claimEncoded = base64url_encode(json_encode($claim));
    
    $signature = '';
    $privateKey = openssl_pkey_get_private($serviceAccountKey['private_key']);
    openssl_sign($headerEncoded . '.' . $claimEncoded, $signature, $privateKey, 'SHA256');
    $signatureEncoded = base64url_encode($signature);
    
    $jwt = $headerEncoded . '.' . $claimEncoded . '.' . $signatureEncoded;
    
    // Exchange JWT for access token
    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, 'https://oauth2.googleapis.com/token');
    curl_setopt($ch, CURLOPT_POST, true);
    curl_setopt($ch, CURLOPT_POSTFIELDS, http_build_query(array(
        'grant_type' => 'urn:ietf:params:oauth:grant-type:jwt-bearer',
        'assertion' => $jwt,
    )));
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    
    $response = curl_exec($ch);
    curl_close($ch);
    
    $data = json_decode($response, true);
    return isset($data['access_token']) ? $data['access_token'] : false;
}

/**
 * Base64 URL encode helper
 */
function base64url_encode($data) {
    return rtrim(strtr(base64_encode($data), '+/', '-_'), '=');
}

/**
 * Hook: Send notification when birthday is published
 * Add this to your WordPress plugin's __construct() method:
 * add_action('transition_post_status', array($this, 'send_birthday_notification'), 10, 3);
 */
function send_birthday_notification($new_status, $old_status, $post) {
    if ($post->post_type !== 'birthdays') return;
    if ($new_status !== 'publish' || $old_status === 'publish') return;
    
    $title = 'Birthday Today! 🎂';
    $body = 'Happy Birthday to ' . get_the_title($post->ID);
    
    send_fcm_v1_notification(
        $title,
        $body,
        'birthdays',
        array(
            'type' => 'birthday',
            'id' => (string) $post->ID,
        )
    );
}

/**
 * Hook: Send notification when news is published
 */
function send_news_notification($new_status, $old_status, $post) {
    if ($post->post_type !== 'post') return;
    if ($new_status !== 'publish' || $old_status === 'publish') return;
    
    $title = 'New Article Published 📰';
    $body = get_the_title($post->ID);
    
    send_fcm_v1_notification(
        $title,
        $body,
        'news',
        array(
            'type' => 'news',
            'id' => (string) $post->ID,
        )
    );
}

?>
