<?php

require_once __DIR__ . '/parent_portal.php';
require_once __DIR__ . '/../staff/academics/includes/functions.php';

function birthday_notification_log(
    PDO $pdo,
    int $studentId,
    int $year,
    string $channel,
    string $recipient
): array {
    $recipientHash = hash('sha256', strtolower(trim($recipient)));
    $insert = $pdo->prepare(
        "INSERT IGNORE INTO student_birthday_notification_log
            (student_id, birthday_year, channel, recipient_hash)
         VALUES (?, ?, ?, ?)"
    );
    $insert->execute([$studentId, $year, $channel, $recipientHash]);

    $select = $pdo->prepare(
        "SELECT status, attempt_count
         FROM student_birthday_notification_log
         WHERE student_id = ? AND birthday_year = ? AND channel = ? AND recipient_hash = ?
         LIMIT 1"
    );
    $select->execute([$studentId, $year, $channel, $recipientHash]);
    $log = $select->fetch(PDO::FETCH_ASSOC);
    if (!$log) {
        throw new RuntimeException('Birthday notification log row could not be loaded.');
    }

    return ['hash' => $recipientHash, 'status' => $log['status'], 'attempts' => (int) $log['attempt_count']];
}

function birthday_notification_mark(
    PDO $pdo,
    int $studentId,
    int $year,
    string $channel,
    string $recipientHash,
    string $status,
    ?string $error = null
): void {
    $statement = $pdo->prepare(
        "UPDATE student_birthday_notification_log
         SET status = ?,
             attempt_count = attempt_count + 1,
             last_attempt_at = NOW(),
             sent_at = CASE WHEN ? = 'sent' THEN NOW() ELSE sent_at END,
             last_error = ?
         WHERE student_id = ? AND birthday_year = ? AND channel = ? AND recipient_hash = ?"
    );
    $statement->execute([$status, $status, $error, $studentId, $year, $channel, $recipientHash]);
}

function birthday_notification_student_has_sent(PDO $pdo, int $studentId, int $year): bool
{
    $statement = $pdo->prepare(
        "SELECT 1
         FROM student_birthday_notification_log
         WHERE student_id = ? AND birthday_year = ? AND status = 'sent'
         LIMIT 1"
    );
    $statement->execute([$studentId, $year]);

    return (bool) $statement->fetchColumn();
}

function birthday_notification_recipients(array $student): array
{
    $recipients = ['email' => [], 'sms' => []];
    foreach (['father', 'mother'] as $role) {
        $name = trim((string) ($student[$role . '_name'] ?? '')) ?: 'Parent/Guardian';
        $email = trim((string) ($student[$role . '_email'] ?? ''));
        if (filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $recipients['email'][strtolower($email)] = ['address' => $email, 'name' => $name];
        }

        $phone = parent_portal_normalize_contact($student[$role . '_contact'] ?? null);
        if (preg_match('/^233\d{9}$/', $phone)) {
            $recipients['sms'][$phone] = ['number' => $phone, 'name' => $name];
        }
    }

    return $recipients;
}

function birthday_notification_send_email(array $student, array $recipient): bool
{
    $studentName = trim(implode(' ', array_filter([
        $student['first_name'] ?? '',
        $student['middle_name'] ?? '',
        $student['last_name'] ?? '',
    ])));
    $safeStudent = htmlspecialchars($studentName, ENT_QUOTES, 'UTF-8');
    $schoolName = "NKUM A.W.M.A 'B' Basic School";
    $date = date('j F Y');

    return academics_send_email(
        $recipient['address'],
        $recipient['name'],
        'Happy Birthday, ' . $studentName . ' - Birthday wishes from ' . $schoolName,
        '<div style="max-width:680px;margin:0 auto;padding:32px;border:1px solid #e6ded2;color:#292522;font-family:Georgia,serif;line-height:1.75">'
            . '<div style="border-bottom:2px solid #c49a50;padding-bottom:14px">'
            . '<h2 style="margin:0;color:#3b2418">' . htmlspecialchars($schoolName, ENT_QUOTES, 'UTF-8') . '</h2>'
            . '<p style="margin:6px 0 0;color:#766d63">Date: ' . htmlspecialchars($date, ENT_QUOTES, 'UTF-8') . '</p></div>'
            . '<h3 style="margin:24px 0 14px;color:#3b2418">🎉🎂 HAPPY BIRTHDAY! 🎂🎉</h3>'
            . '<p>Dear ' . $safeStudent . ',</p>'
            . '<p>Wishing you a wonderful birthday filled with happiness, laughter, love, and countless blessings.</p>'
            . '<p>May this new chapter of your life bring you greater wisdom, good health, academic excellence, and success in everything you do.</p>'
            . '<p>Keep believing in yourself, stay focused on your dreams, and remember that your future is full of possibilities.</p>'
            . '<p>May God guide your steps and grant you many more beautiful years ahead.</p>'
            . '<p><strong>Happy Birthday! Keep shining and making us proud! 🎈🎁❤️</strong></p>'
            . '<p style="margin-top:28px">Yours faithfully,<br><strong>The Headmaster and Staff</strong><br>'
            . htmlspecialchars($schoolName, ENT_QUOTES, 'UTF-8') . '</p></div>',
        "🎉🎂 HAPPY BIRTHDAY! 🎂🎉\n\n"
            . "Dear {$studentName},\n\n"
            . "Wishing you a wonderful birthday filled with happiness, laughter, love, and countless blessings.\n\n"
            . "May this new chapter of your life bring you greater wisdom, good health, academic excellence, and success in everything you do.\n\n"
            . "Keep believing in yourself, stay focused on your dreams, and remember that your future is full of possibilities.\n\n"
            . "May God guide your steps and grant you many more beautiful years ahead.\n\n"
            . "Happy Birthday! Keep shining and making us proud! 🎈🎁❤️\n\n"
            . "Yours faithfully,\nThe Headmaster and Staff\n{$schoolName}"
    );
}

function birthday_notification_send_sms(array $student, array $recipient, array $config): void
{
    if (!function_exists('curl_init')) {
        throw new RuntimeException('SMS sending is unavailable because PHP cURL is not enabled.');
    }

    $apiKey = trim($config['api_key'] ?? '');
    $senderId = trim($config['sender_id'] ?? '');
    $endpoint = trim($config['endpoint'] ?? '');
    if ($apiKey === '' || $senderId === '' || $endpoint === '') {
        throw new RuntimeException('SMS configuration is missing the API key, sender ID, or endpoint.');
    }

    $studentName = trim(implode(' ', array_filter([
        $student['first_name'] ?? '',
        $student['middle_name'] ?? '',
        $student['last_name'] ?? '',
    ])));
    $message = "🎉🎂 HAPPY BIRTHDAY, {$studentName}! 🎂🎉 "
        . "Wishing you happiness, laughter, love, and countless blessings. May this new chapter bring you wisdom, good health, academic excellence, and success. "
        . "Keep believing in yourself and focused on your dreams. May God guide your steps and grant you many more beautiful years. "
        . "Keep shining and making us proud! - The Headmaster and Staff, NKUM A.W.M.A 'B' Basic School";
    $curl = curl_init($endpoint);
    if ($curl === false) {
        throw new RuntimeException('Could not initialize the SMS provider request.');
    }

    curl_setopt_array($curl, [
        CURLOPT_POST => true,
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_CONNECTTIMEOUT => 10,
        CURLOPT_TIMEOUT => 30,
        CURLOPT_HTTPHEADER => [
            'Content-Type: application/json',
            'Accept: application/json',
            'api-key: ' . $apiKey,
        ],
        CURLOPT_POSTFIELDS => json_encode([
            'recipients' => [$recipient['number']],
            'sender' => $senderId,
            'message' => $message,
        ], JSON_UNESCAPED_UNICODE | JSON_THROW_ON_ERROR),
    ]);

    $response = curl_exec($curl);
    $curlError = curl_error($curl);
    $statusCode = (int) curl_getinfo($curl, CURLINFO_HTTP_CODE);
    curl_close($curl);

    if ($response === false || $curlError !== '') {
        throw new RuntimeException('SMS provider connection failed: ' . $curlError);
    }
    $decoded = json_decode($response, true);
    if ($statusCode < 200 || $statusCode >= 300
        || !is_array($decoded)
        || strtolower((string) ($decoded['status'] ?? '')) !== 'success') {
        throw new RuntimeException('SMS provider did not confirm the birthday message (HTTP ' . $statusCode . ').');
    }
}
