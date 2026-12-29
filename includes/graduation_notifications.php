<?php

require_once __DIR__ . '/../vendor/autoload.php';
require_once __DIR__ . '/parent_portal.php';

function send_graduation_notifications(PDO $pdo, int $studentId): array
{
    $result = [
        'email' => ['sent' => 0, 'failed' => 0, 'unavailable' => 0],
        'sms' => ['sent' => 0, 'failed' => 0, 'unavailable' => 0, 'detail' => ''],
    ];
    $student_stmt = $pdo->prepare(
        "SELECT first_name, middle_name, last_name, admission_number,
                father_name, father_email, father_contact,
                mother_name, mother_email, mother_contact
         FROM students
         WHERE id = ? AND status = 'graduated'
         LIMIT 1"
    );
    $student_stmt->execute([$studentId]);
    $student = $student_stmt->fetch(PDO::FETCH_ASSOC);
    if (!$student) {
        throw new RuntimeException('Graduated student details could not be loaded for parent notifications.');
    }

    $student_name = trim(implode(' ', array_filter([
        $student['first_name'] ?? '',
        $student['middle_name'] ?? '',
        $student['last_name'] ?? '',
    ])));
    $student_id = trim((string) ($student['admission_number'] ?? ''));
    $recipients = ['email' => [], 'sms' => []];
    foreach (['father', 'mother'] as $role) {
        $parent_name = trim((string) ($student[$role . '_name'] ?? '')) ?: 'Parent/Guardian';
        $email = trim((string) ($student[$role . '_email'] ?? ''));
        if (filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $recipients['email'][strtolower($email)] = ['address' => $email, 'name' => $parent_name];
        } else {
            $result['email']['unavailable']++;
        }

        $phone = parent_portal_normalize_contact($student[$role . '_contact'] ?? null);
        if (preg_match('/^233\d{9}$/', $phone)) {
            $recipients['sms'][$phone] = ['number' => $phone, 'name' => $parent_name];
        } else {
            $result['sms']['unavailable']++;
        }
    }

    if ($recipients['email']) {
        try {
            $config_path = __DIR__ . '/../db/email.php';
            if (!is_file($config_path)) {
                throw new RuntimeException('Email configuration is unavailable.');
            }
            $config = require $config_path;
            foreach ($recipients['email'] as $recipient) {
                try {
                    $mailer = new PHPMailer\PHPMailer\PHPMailer(true);
                    $mailer->isSMTP();
                    $mailer->Host = trim($config['smtp_host'] ?? 'smtp.gmail.com');
                    $mailer->SMTPAuth = true;
                    $mailer->Username = trim($config['smtp_username'] ?? '');
                    $mailer->Password = trim($config['smtp_password'] ?? '');
                    $mailer->CharSet = 'UTF-8';
                    $mailer->Timeout = 30;
                    $mailer->SMTPSecure = strtolower($config['smtp_secure'] ?? 'ssl') === 'ssl'
                        ? PHPMailer\PHPMailer\PHPMailer::ENCRYPTION_SMTPS
                        : PHPMailer\PHPMailer\PHPMailer::ENCRYPTION_STARTTLS;
                    $mailer->Port = (int) ($config['smtp_port'] ?? 465);
                    $mailer->setFrom(
                        $config['from_email'] ?? $mailer->Username,
                        $config['from_name'] ?? "NKUM A.W.M.A 'B' Basic School"
                    );
                    $mailer->addAddress($recipient['address'], $recipient['name']);
                    $mailer->Subject = 'Graduation notice for ' . $student_name;
                    $mailer->isHTML(true);
                    $safe_parent = htmlspecialchars($recipient['name'], ENT_QUOTES, 'UTF-8');
                    $safe_student = htmlspecialchars($student_name, ENT_QUOTES, 'UTF-8');
                    $safe_student_id = htmlspecialchars($student_id, ENT_QUOTES, 'UTF-8');
                    $mailer->Body = '<p>Dear ' . $safe_parent . ',</p>'
                        . '<p>We are pleased to inform you that <strong>' . $safe_student . '</strong>'
                        . ' (Student ID: <strong>' . $safe_student_id . '</strong>) has graduated from '
                        . "NKUM A.W.M.A 'B' Basic School.</p>"
                        . "<p>Congratulations to your family on this achievement.</p>"
                        . "<p>NKUM A.W.M.A 'B' Basic School</p>";
                    $mailer->AltBody = "Dear {$recipient['name']},\n\n"
                        . "We are pleased to inform you that {$student_name} (Student ID: {$student_id}) "
                        . "has graduated from NKUM A.W.M.A 'B' Basic School.\n\n"
                        . "Congratulations to your family on this achievement.\n\nNKUM A.W.M.A 'B' Basic School";
                    $mailer->send();
                    $result['email']['sent']++;
                } catch (Throwable $error) {
                    error_log('Student graduation email failed: ' . $error->getMessage());
                    $result['email']['failed']++;
                }
            }
        } catch (Throwable $error) {
            error_log('Student graduation email setup failed: ' . $error->getMessage());
            $result['email']['failed'] += count($recipients['email']);
        }
    }

    if ($recipients['sms']) {
        try {
            if (!function_exists('curl_init')) {
                throw new RuntimeException('SMS sending is unavailable on this server.');
            }
            $config_path = __DIR__ . '/../db/sms.php';
            if (!is_file($config_path)) {
                throw new RuntimeException('SMS configuration is unavailable.');
            }
            $config = require $config_path;
            $api_key = trim($config['api_key'] ?? '');
            $sender_id = trim($config['sender_id'] ?? '');
            $endpoint = trim($config['endpoint'] ?? '');
            $missing_settings = [];
            if ($api_key === '') $missing_settings[] = 'API key';
            if ($sender_id === '') $missing_settings[] = 'sender ID';
            if ($endpoint === '') $missing_settings[] = 'endpoint';
            if ($missing_settings) {
                throw new RuntimeException('SMS configuration missing ' . implode(', ', $missing_settings) . '.');
            }

            foreach ($recipients['sms'] as $recipient) {
                $message = "Dear {$recipient['name']}, {$student_name} (Student ID: {$student_id}) "
                    . "has graduated from NKUM A.W.M.A 'B' Basic School. Congratulations to your family.";
                $curl = curl_init($endpoint);
                curl_setopt_array($curl, [
                    CURLOPT_POST => true,
                    CURLOPT_RETURNTRANSFER => true,
                    CURLOPT_CONNECTTIMEOUT => 10,
                    CURLOPT_TIMEOUT => 30,
                    CURLOPT_HTTPHEADER => [
                        'Content-Type: application/json',
                        'Accept: application/json',
                        'api-key: ' . $api_key,
                    ],
                    CURLOPT_POSTFIELDS => json_encode([
                        'recipients' => [$recipient['number']],
                        'sender' => $sender_id,
                        'message' => $message,
                    ], JSON_UNESCAPED_UNICODE | JSON_THROW_ON_ERROR),
                ]);
                $response = curl_exec($curl);
                $curl_error = curl_error($curl);
                $status_code = (int) curl_getinfo($curl, CURLINFO_HTTP_CODE);
                curl_close($curl);
                $decoded = is_string($response) ? json_decode($response, true) : null;
                if ($response === false || $curl_error) {
                    throw new RuntimeException('SMS provider connection failed' . ($curl_error ? ': ' . $curl_error : '.'));
                }
                if ($status_code < 200 || $status_code >= 300
                    || !is_array($decoded) || strtolower((string) ($decoded['status'] ?? '')) !== 'success') {
                    $reason = match ($status_code) {
                        401 => 'API key was rejected',
                        402 => 'insufficient balance or invalid coverage',
                        403 => 'SMS gateway is inactive',
                        422 => 'request validation failed; check the registered sender ID and recipient',
                        500 => 'Arkesel service error',
                        default => 'provider did not confirm the request',
                    };
                    throw new RuntimeException('SMS rejected (HTTP ' . $status_code . ': ' . $reason . ').');
                }
                $result['sms']['sent']++;
            }
        } catch (Throwable $error) {
            error_log('Student graduation SMS failed: ' . $error->getMessage());
            $result['sms']['detail'] = $error->getMessage();
            $result['sms']['failed'] += count($recipients['sms']) - $result['sms']['sent'];
        }
    }

    return $result;
}

function graduation_notification_summary(array $result): string
{
    $format_channel = static function (array $channel): string {
        $parts = [];
        if (($channel['sent'] ?? 0) > 0) $parts[] = $channel['sent'] . ' sent';
        if (($channel['failed'] ?? 0) > 0) $parts[] = $channel['failed'] . ' failed';
        if (($channel['unavailable'] ?? 0) > 0) $parts[] = $channel['unavailable'] . ' unavailable';
        return implode(', ', $parts) ?: 'none';
    };

    $summary = ' Parent notifications — email: ' . $format_channel($result['email'] ?? [])
        . '; SMS: ' . $format_channel($result['sms'] ?? []) . '.';
    $sms_detail = $result['sms']['detail'] ?? [];
    if (is_string($sms_detail) && $sms_detail !== '') {
        $sms_detail = [$sms_detail];
    }
    if (is_array($sms_detail)) {
        $sms_detail = array_values(array_unique(array_filter($sms_detail, 'is_string')));
        if ($sms_detail) {
            $summary .= ' SMS detail: ' . implode('; ', $sms_detail);
        }
    }

    return $summary;
}
