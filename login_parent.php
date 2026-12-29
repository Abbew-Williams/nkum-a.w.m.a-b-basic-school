<?php
/**
 * NKUM A.W.M.A 'B' Basic School — Parent Login Handler
 */
session_start();

require_once __DIR__ . '/vendor/autoload.php';

require_once __DIR__ . '/db/db_connect.php';
require_once __DIR__ . '/staff/includes/activity_log.php';

// Default redirect location
$redirect_to = $_SERVER['HTTP_REFERER'] ?? 'index.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: ' . $redirect_to);
    exit;
}

$identifier = trim((string) ($_POST['identifier'] ?? $_POST['email'] ?? ''));
$password = trim($_POST['password'] ?? '');
$return_to_candidate = trim((string) ($_POST['return_to'] ?? ''));
$parent_return_to = preg_match('/\Aparent\/children\/child\.php\?student_id=[1-9][0-9]*\z/', $return_to_candidate)
    ? $return_to_candidate
    : '';
$parent_login_url = 'index.php?view=login&role=parent'
    . ($parent_return_to !== '' ? '&return_to=' . rawurlencode($parent_return_to) : '');
if ($parent_return_to !== '') {
    $_SESSION['parent_login_return_to'] = $parent_return_to;
} else {
    unset($_SESSION['parent_login_return_to']);
}

if ($identifier === '' || $password === '') {
    $_SESSION['parent_login_error'] = 'Enter your email or contact number and password. For first-time access, use the student ID as the password.';
    header('Location: ' . $parent_login_url);
    exit;
}

try {
    $normalize_ghana_contact = static function (string $contact): string {
        $digits = preg_replace('/\D+/', '', trim($contact));
        if ($digits === '') return '';
        if (str_starts_with($digits, '233') && strlen($digits) === 12) return $digits;
        if (strlen($digits) === 10 && str_starts_with($digits, '0')) return '233' . substr($digits, 1);
        if (strlen($digits) === 9) return '233' . $digits;
        return $digits;
    };

    $pdo->exec("CREATE TABLE IF NOT EXISTS parents (
        id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
        name VARCHAR(150) NOT NULL,
        email VARCHAR(190) NULL UNIQUE,
        contact VARCHAR(50) NULL,
        student_id VARCHAR(20) NULL,
        location VARCHAR(150) NULL,
        occupation VARCHAR(150) NULL,
        profile_image VARCHAR(255) NULL,
        password VARCHAR(255) NOT NULL,
        must_change_password TINYINT(1) NOT NULL DEFAULT 1,
        password_reset_pending TINYINT(1) NOT NULL DEFAULT 0,
        created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
    try {
        $pdo->exec("ALTER TABLE parents ADD COLUMN student_id VARCHAR(20) NULL AFTER contact");
    } catch (PDOException $error) {
        // Column already exists.
    }
    try {
        $pdo->exec("ALTER TABLE parents ADD COLUMN role VARCHAR(20) NULL AFTER student_id");
    } catch (PDOException $error) {
        // Column already exists.
    }
    $reset_flag_exists = (int) $pdo->query(
        "SELECT COUNT(*) FROM information_schema.columns
         WHERE table_schema = DATABASE() AND table_name = 'parents' AND column_name = 'password_reset_pending'"
    )->fetchColumn() > 0;
    if (!$reset_flag_exists) {
        $pdo->exec("ALTER TABLE parents ADD COLUMN password_reset_pending TINYINT(1) NOT NULL DEFAULT 0");
    }

    $is_email_identifier = filter_var($identifier, FILTER_VALIDATE_EMAIL) !== false;
    $identifier_digits = preg_replace('/\D+/', '', $identifier);
    if (str_starts_with($identifier_digits, '0')) $identifier_digits = '233' . substr($identifier_digits, 1);
    $is_student_id_first_login = false;
    $contact_expression = "CASE WHEN LEFT(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(TRIM(contact), ' ', ''), '+', ''), '-', ''), '(', ''), ')', ''), 1) = '0' THEN CONCAT('233', SUBSTRING(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(TRIM(contact), ' ', ''), '+', ''), '-', ''), '(', ''), ')', ''), 2)) ELSE REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(TRIM(contact), ' ', ''), '+', ''), '-', ''), '(', ''), ')', '') END";
    $stmt = $pdo->prepare("SELECT id, name, email, contact, student_id, password, must_change_password FROM parents WHERE LOWER(TRIM(email)) = LOWER(TRIM(?)) OR (? <> '' AND {$contact_expression} = ?) ORDER BY id DESC");
    $stmt->execute([$identifier, $identifier_digits, $identifier_digits]);
    $matching_parent_accounts = $stmt->fetchAll(PDO::FETCH_ASSOC);
    $parent = $matching_parent_accounts[0] ?? null;

    if ($password !== '') {
        $matching_student = null;
        $student_stmt = $pdo->prepare("SELECT admission_number, father_name, father_email, father_contact, father_location, father_occupation,
            mother_name, mother_email, mother_contact, mother_location, mother_occupation
            FROM students WHERE status = 'active' AND admission_number = ? ORDER BY id DESC");
        $student_stmt->execute([$password]);
        $student_rows = $student_stmt->fetchAll(PDO::FETCH_ASSOC);
        foreach ($student_rows as $student_row) {
            $father_matches = !$is_email_identifier
                && $normalize_ghana_contact((string) ($student_row['father_contact'] ?? '')) === $identifier_digits;
            $mother_matches = !$is_email_identifier
                && $normalize_ghana_contact((string) ($student_row['mother_contact'] ?? '')) === $identifier_digits;
            $father_email_matches = $is_email_identifier
                && strtolower(trim((string) ($student_row['father_email'] ?? ''))) === strtolower($identifier);
            $mother_email_matches = $is_email_identifier
                && strtolower(trim((string) ($student_row['mother_email'] ?? ''))) === strtolower($identifier);
            if ($father_matches || $mother_matches || $father_email_matches || $mother_email_matches) {
                $is_student_id_first_login = true;
                $matching_student = $student_row;
                $matching_student['_prefix'] = ($father_matches || $father_email_matches) ? 'father_' : 'mother_';
                $matching_student['_role'] = ($father_matches || $father_email_matches) ? 'father' : 'mother';
                break;
            }
        }

        if ($matching_student) {
            $student_id = trim((string) ($matching_student['admission_number'] ?? ''));
            $prefix = (string) $matching_student['_prefix'];
            $role = (string) $matching_student['_role'];
            $role_parent = $pdo->prepare("SELECT id, name, email, contact, student_id, role, password, must_change_password FROM parents WHERE student_id = ? AND role = ? LIMIT 1");
            $role_parent->execute([$student_id, $role]);
            $student_parent = $role_parent->fetch(PDO::FETCH_ASSOC);

            if (!$student_parent) {
                $candidate_contact = trim((string) ($matching_student[$prefix . 'contact'] ?? ''));
                $candidate_rows = $pdo->prepare("SELECT id, name, email, contact, student_id, role, password, must_change_password FROM parents WHERE student_id = ?");
                $candidate_rows->execute([$student_id]);
                foreach ($candidate_rows->fetchAll(PDO::FETCH_ASSOC) as $candidate_parent) {
                    if ($normalize_ghana_contact((string) ($candidate_parent['contact'] ?? '')) !== ''
                        && $normalize_ghana_contact((string) ($candidate_parent['contact'] ?? '')) === $normalize_ghana_contact($candidate_contact)) {
                        $student_parent = $candidate_parent;
                        $pdo->prepare("UPDATE parents SET role = ? WHERE id = ?")->execute([$role, (int) $candidate_parent['id']]);
                        break;
                    }
                }
            }

            if ($student_parent) {
                $parent = $student_parent;
            } elseif ($student_id !== '') {
                $candidate_email = filter_var($matching_student[$prefix . 'email'] ?? '', FILTER_VALIDATE_EMAIL)
                    ? (string) $matching_student[$prefix . 'email']
                    : null;
                if ($candidate_email !== null) {
                    $email_owner = $pdo->prepare("SELECT id FROM parents WHERE LOWER(TRIM(email)) = LOWER(TRIM(?)) LIMIT 1");
                    $email_owner->execute([$candidate_email]);
                    if ($email_owner->fetchColumn() !== false) $candidate_email = null;
                }
                $candidate_password = password_hash($student_id, PASSWORD_DEFAULT);
                $insert = $pdo->prepare("INSERT INTO parents (name, email, contact, student_id, role, location, occupation, password, must_change_password) VALUES (?, ?, ?, ?, ?, ?, ?, ?, 1)");
                $insert->execute([
                    trim((string) ($matching_student[$prefix . 'name'] ?? '')) ?: 'Parent',
                    $candidate_email,
                    $matching_student[$prefix . 'contact'] ?: null,
                    $student_id,
                    $role,
                    $matching_student[$prefix . 'location'] ?: null,
                    $matching_student[$prefix . 'occupation'] ?: null,
                    $candidate_password,
                ]);
                $parent = [
                    'id' => (int) $pdo->lastInsertId(),
                    'name' => trim((string) ($matching_student[$prefix . 'name'] ?? '')) ?: 'Parent',
                    'email' => $candidate_email,
                    'contact' => $matching_student[$prefix . 'contact'] ?? '',
                    'student_id' => $student_id,
                    'role' => $role,
                    'password' => $candidate_password,
                    'must_change_password' => 1,
                ];
            }
        }
    }

    if ($is_student_id_first_login && $parent && (int) ($parent['must_change_password'] ?? 1) === 1 && trim((string) ($parent['student_id'] ?? '')) === '') {
        $student_lookup = $pdo->prepare("SELECT admission_number FROM students
            WHERE status = 'active' AND admission_number = ? AND (
                LOWER(TRIM(father_email)) = LOWER(TRIM(?))
                OR LOWER(TRIM(mother_email)) = LOWER(TRIM(?))
                OR CASE WHEN LEFT(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(TRIM(father_contact), ' ', ''), '+', ''), '-', ''), '(', ''), ')', ''), 1) = '0'
                    THEN CONCAT('233', SUBSTRING(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(TRIM(father_contact), ' ', ''), '+', ''), '-', ''), '(', ''), ')', ''), 2))
                    ELSE REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(TRIM(father_contact), ' ', ''), '+', ''), '-', ''), '(', ''), '') END = ?
                OR CASE WHEN LEFT(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(TRIM(mother_contact), ' ', ''), '+', ''), '-', ''), '(', ''), ')', ''), 1) = '0'
                    THEN CONCAT('233', SUBSTRING(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(TRIM(mother_contact), ' ', ''), '+', ''), '-', ''), '(', ''), ')', ''), 2))
                    ELSE REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(TRIM(mother_contact), ' ', ''), '+', ''), '-', ''), '(', ''), '') END = ?
            )
            ORDER BY id DESC LIMIT 1");
        $student_lookup->execute([
            $password,
            (string) ($parent['email'] ?? ''),
            (string) ($parent['email'] ?? ''),
            $identifier_digits,
            $identifier_digits,
        ]);
        $student_id = trim((string) ($student_lookup->fetchColumn() ?: ''));
        if ($student_id !== '') {
            $pdo->prepare("UPDATE parents SET student_id = ? WHERE id = ?")->execute([$student_id, (int) $parent['id']]);
            $pdo->prepare("UPDATE parents SET password = ? WHERE id = ? AND must_change_password = 1")->execute([password_hash($student_id, PASSWORD_DEFAULT), (int) $parent['id']]);
            $parent['student_id'] = $student_id;
        }
    }

    if (!$parent) {
        $student = null;
        $student_stmt = $pdo->prepare("SELECT admission_number, father_name, father_email, father_contact, father_location, father_occupation,
            mother_name, mother_email, mother_contact, mother_location, mother_occupation
            FROM students WHERE status = 'active' AND admission_number = ? ORDER BY id DESC");
        $student_stmt->execute([$password]);
        foreach ($student_stmt->fetchAll(PDO::FETCH_ASSOC) as $candidate) {
            $matches_email = $is_email_identifier && (
                strtolower(trim((string) ($candidate['father_email'] ?? ''))) === strtolower($identifier)
                || strtolower(trim((string) ($candidate['mother_email'] ?? ''))) === strtolower($identifier)
            );
            $matches_father_contact = $normalize_ghana_contact((string) ($candidate['father_contact'] ?? '')) === $identifier_digits;
            $matches_mother_contact = $normalize_ghana_contact((string) ($candidate['mother_contact'] ?? '')) === $identifier_digits;
            if ($matches_email || $matches_father_contact || $matches_mother_contact) {
                $student = $candidate;
                $father_match = $matches_email
                    ? strtolower(trim((string) ($candidate['father_email'] ?? ''))) === strtolower($identifier)
                    : $matches_father_contact;
                $student['_prefix'] = $father_match ? 'father_' : 'mother_';
                break;
            }
        }
        if ($student && $is_student_id_first_login) {
            $student_id = trim((string) ($student['admission_number'] ?? ''));
            $prefix = (string) ($student['_prefix'] ?? 'father_');
            $parent = [
                'name' => trim((string) ($student[$prefix . 'name'] ?? '')) ?: 'Parent',
                'email' => filter_var($identifier, FILTER_VALIDATE_EMAIL) ? $identifier : ($student[$prefix . 'email'] ?? ''),
                'contact' => $student[$prefix . 'contact'] ?? '',
                'student_id' => $student_id,
                'password' => password_hash($student_id, PASSWORD_DEFAULT),
                'must_change_password' => 1,
            ];
            $insert = $pdo->prepare("INSERT INTO parents (name, email, contact, student_id, location, occupation, password, must_change_password) VALUES (?, ?, ?, ?, ?, ?, ?, 1)");
            $insert->execute([
                $parent['name'],
                filter_var($parent['email'], FILTER_VALIDATE_EMAIL) ? $parent['email'] : null,
                $parent['contact'] ?: null,
                $student_id ?: null,
                $student[$prefix . 'location'] ?: null,
                $student[$prefix . 'occupation'] ?: null,
                $parent['password'],
            ]);
            $parent['id'] = (int) $pdo->lastInsertId();
        }
    }

    // Verify password
    $password_matches = false;
    if ($parent) {
        if ((int) ($parent['must_change_password'] ?? 1) === 1) {
            $student_id = trim((string) ($parent['student_id'] ?? ''));
            $password_matches = $student_id !== '' && hash_equals($student_id, $password);
        }
        if (!$password_matches && !$is_student_id_first_login) {
            foreach ($matching_parent_accounts as $candidate_parent) {
                if ((int) ($candidate_parent['must_change_password'] ?? 1) === 0
                    && password_verify($password, (string) $candidate_parent['password'])) {
                    $parent = $candidate_parent;
                    $password_matches = true;
                    break;
                }
            }
        }
    }
    if ($password_matches) {
        // Login successful
        session_regenerate_id(true); // Prevent session fixation
        $_SESSION['parent_id'] = $parent['id'];
        $_SESSION['parent_name'] = $parent['name'];
        $_SESSION['parent_must_change_password'] = (int) ($parent['must_change_password'] ?? 1);
        try {
            school_activity_log_record(
                $pdo,
                'login',
                'Parent logged in: ' . (string) $parent['name'],
                'Successful parent portal login',
                'parent',
                (int) $parent['id']
            );
        } catch (PDOException $activity_error) {
            error_log('Parent login activity could not be recorded: ' . $activity_error->getMessage());
        }
        
        $return_to = (string) ($_SESSION['parent_login_return_to'] ?? '');
        unset($_SESSION['parent_login_return_to']);
        if ((int) ($parent['must_change_password'] ?? 1) === 0
            && preg_match('/\Aparent\/children\/child\.php\?student_id=[1-9][0-9]*\z/', $return_to)) {
            header('Location: ' . gss_url($return_to));
        } else {
            header('Location: ' . gss_url('parent/dashboard.php'));
        }
        exit;
    } else {
        // Login failed
        $_SESSION['parent_login_error'] = 'Invalid email/contact or password. For first-time access, use the student ID as the password.';
        header('Location: ' . $parent_login_url);
        exit;
    }
} catch (PDOException $e) {
    error_log("Parent login error: " . $e->getMessage());
    $_SESSION['parent_login_error'] = 'An error occurred. Please try again later.';
    header('Location: ' . $parent_login_url);
    exit;
}