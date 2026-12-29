<?php

if (PHP_SAPI !== 'cli') {
    http_response_code(404);
    exit;
}

date_default_timezone_set('Africa/Accra');

require_once __DIR__ . '/../db/db_connect.php';
require_once __DIR__ . '/../includes/student_birthday_notifications.php';

$dryRun = in_array('--dry-run', $argv, true);
$install = in_array('--install', $argv, true);
$today = new DateTimeImmutable('today', new DateTimeZone('Africa/Accra'));
$month = (int) $today->format('n');
$day = (int) $today->format('j');

try {
    if ($install) {
        $migrationPath = __DIR__ . '/../database/migrations/2026_12_06_create_student_birthday_notification_log.sql';
        $migration = file_get_contents($migrationPath);
        if ($migration === false) {
            throw new RuntimeException('Birthday notification log migration could not be read.');
        }
        $pdo->exec($migration);
        fwrite(STDOUT, "Birthday notification log table is ready.\n");
        exit(0);
    }

    $lock = $pdo->query("SELECT GET_LOCK('nkum_birthday_notifications', 0)")->fetchColumn();
    if ((int) $lock !== 1) {
        throw new RuntimeException('Another birthday notification run is already in progress.');
    }

    $students = $pdo->prepare(
        "SELECT id, first_name, middle_name, last_name, date_of_birth,
                father_name, father_email, father_contact,
                mother_name, mother_email, mother_contact
         FROM students
         WHERE status = 'active'
           AND date_of_birth IS NOT NULL
           AND (
                (MONTH(date_of_birth) = :month AND DAY(date_of_birth) = :day)
                OR (:leap_month = 3 AND :leap_day = 1
                    AND MONTH(date_of_birth) = 2 AND DAY(date_of_birth) = 29)
           )"
    );
    $students->execute([
        'month' => $month,
        'day' => $day,
        'leap_month' => $month,
        'leap_day' => $day,
    ]);
    $birthdayStudents = $students->fetchAll(PDO::FETCH_ASSOC);

    if ($dryRun) {
        $emailCount = 0;
        $smsCount = 0;
        foreach ($birthdayStudents as $student) {
            $recipients = birthday_notification_recipients($student);
            $emailCount += count($recipients['email']);
            $smsCount += count($recipients['sms']);
        }
        printf(
            "Dry run for %s: %d active student(s), %d email recipient(s), %d SMS recipient(s). No messages sent.\n",
            $today->format('Y-m-d'),
            count($birthdayStudents),
            $emailCount,
            $smsCount
        );
        exit(0);
    }

    $emailConfigPath = __DIR__ . '/../db/email.php';
    $smsConfigPath = __DIR__ . '/../db/sms.php';
    $emailConfigAvailable = is_file($emailConfigPath);
    $smsConfig = is_file($smsConfigPath) ? require $smsConfigPath : [];
    $sent = ['email' => 0, 'sms' => 0];
    $failed = ['email' => 0, 'sms' => 0];

    foreach ($birthdayStudents as $student) {
        $studentId = (int) $student['id'];
        $recipients = birthday_notification_recipients($student);

        foreach ($recipients['email'] as $recipient) {
            $log = birthday_notification_log($pdo, $studentId, (int) $today->format('Y'), 'email', $recipient['address']);
            if ($log['status'] === 'sent') {
                continue;
            }

            try {
                if (!$emailConfigAvailable) {
                    throw new RuntimeException('Email configuration file is unavailable.');
                }
                if (!birthday_notification_send_email($student, $recipient)) {
                    throw new RuntimeException('Email helper did not confirm delivery; check the PHP error log.');
                }
                birthday_notification_mark($pdo, $studentId, (int) $today->format('Y'), 'email', $log['hash'], 'sent');
                $sent['email']++;
            } catch (Throwable $error) {
                birthday_notification_mark($pdo, $studentId, (int) $today->format('Y'), 'email', $log['hash'], 'failed', $error->getMessage());
                error_log('Student birthday email failed: ' . $error->getMessage());
                $failed['email']++;
            }
        }

        foreach ($recipients['sms'] as $recipient) {
            $log = birthday_notification_log($pdo, $studentId, (int) $today->format('Y'), 'sms', $recipient['number']);
            if ($log['status'] === 'sent') {
                continue;
            }

            try {
                birthday_notification_send_sms($student, $recipient, $smsConfig);
                birthday_notification_mark($pdo, $studentId, (int) $today->format('Y'), 'sms', $log['hash'], 'sent');
                $sent['sms']++;
            } catch (Throwable $error) {
                birthday_notification_mark($pdo, $studentId, (int) $today->format('Y'), 'sms', $log['hash'], 'failed', $error->getMessage());
                error_log('Student birthday SMS failed: ' . $error->getMessage());
                $failed['sms']++;
            }
        }
    }

    printf(
        "Birthday notifications for %s complete. Email: %d sent, %d failed. SMS: %d sent, %d failed.\n",
        $today->format('Y-m-d'),
        $sent['email'],
        $failed['email'],
        $sent['sms'],
        $failed['sms']
    );
    $pdo->query("SELECT RELEASE_LOCK('nkum_birthday_notifications')");
    exit($failed['email'] + $failed['sms'] > 0 ? 1 : 0);
} catch (Throwable $error) {
    if (isset($pdo) && $pdo instanceof PDO) {
        try {
            $pdo->query("SELECT RELEASE_LOCK('nkum_birthday_notifications')");
        } catch (Throwable $releaseError) {
            error_log('Could not release birthday notification lock: ' . $releaseError->getMessage());
        }
    }
    fwrite(STDERR, 'Birthday notification runner failed: ' . $error->getMessage() . PHP_EOL);
    exit(1);
}
