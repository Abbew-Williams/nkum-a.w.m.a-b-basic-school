<?php
/**
 * NKUM A.W.M.A 'B' Basic School — Premium Homepage (index.php)
 * Bootstrap 5.3 + custom "premium" theme (assets/css/premium.css).
 * Same cart / checkout / fee-payment logic as the rest of the site,
 * just a different front end.
 */
session_start();

$requested_view = (string) ($_GET['view'] ?? '');
if ($requested_view === 'portal') {
    $_SESSION['show_school_portal'] = true;
} elseif ($requested_view === 'login') {
    unset($_SESSION['show_school_portal']);
}
$parent_return_candidate = trim((string) ($_GET['return_to'] ?? ''));
$parent_return_to = preg_match('/\Aparent\/children\/child\.php\?student_id=[1-9][0-9]*\z/', $parent_return_candidate)
    ? $parent_return_candidate
    : '';
$show_school_portal = !empty($_SESSION['show_school_portal']);

require_once __DIR__ . '/db/db_connect.php'; 
require_once __DIR__ . '/vendor/autoload.php';

if (!$show_school_portal) {
    $authenticated_home = null;
    if (!empty($_SESSION['user_id'])) {
        $role = (string) ($_SESSION['user_role'] ?? '');
        $authenticated_home = match ($role) {
            'teacher' => gss_url('staff/teacher/dashboard/dashboard.php'),
            'academic' => gss_url('staff/academics/dashboard.php'),
            'admin' => gss_url('staff/admin/admin.php'),
            'accountant' => gss_url('staff/admin/accountant/dashoard/dashboard.php'),
            'store_keeper' => gss_url('staff/store/dashboard/dashboard.php'),
            'media' => gss_url('staff/media/media.php'),
            'headmaster', 'super_admin' => gss_url('staff/superadmin/dashboard/dashboard.php'),
            default => null,
        };
    } elseif (!empty($_SESSION['parent_id'])) {
        $authenticated_home = gss_url('parent/dashboard.php');
    }

    if ($authenticated_home !== null) {
        header('Location: ' . $authenticated_home, true, 303);
        exit;
    }
}

/* ---------------------------------------------------------------------
   Fetch global school settings
--------------------------------------------------------------------- */
$settings = [];
try {
    $settings = $pdo->query("SELECT setting_key, setting_value FROM settings")
                    ->fetchAll(PDO::FETCH_KEY_PAIR);
} catch (PDOException $e) {
    error_log('Settings fetch error: ' . $e->getMessage());
    // Provide defaults if the settings table is missing
    $settings = ['school_name' => 'NKUM A.W.M.A \'B\' Basic School', 'school_logo' => 'assets/images/logo.png'];
}
$login_background_path = trim((string) ($settings['login_background_image'] ?? ''));
if (!preg_match('~\Aassets/images/login-background-[a-f0-9]{32}\.(?:jpg|png|webp)\z~', $login_background_path)) {
    $login_background_path = 'assets/images/logo.png';
}
$login_background_file = __DIR__ . DIRECTORY_SEPARATOR . str_replace('/', DIRECTORY_SEPARATOR, $login_background_path);
if (!is_file($login_background_file) || !is_readable($login_background_file)) {
    $login_background_path = 'assets/images/logo.png';
    $login_background_file = __DIR__ . DIRECTORY_SEPARATOR . 'assets' . DIRECTORY_SEPARATOR . 'images' . DIRECTORY_SEPARATOR . 'logo.png';
}
$login_background_version = is_file($login_background_file) ? (int) filemtime($login_background_file) : 1;
$login_background_url = gss_url($login_background_path) . '?v=' . $login_background_version;
$school_name = "NKUM A.W.M.A 'B' BASIC SCHOOL";
$school_logo = 'assets/images/favicon.png';
$school_motto = 'KNOWLEDGE IS POWER';
$school_address = 'Agona Nkum, Ghana';
$school_phone = $settings['school_phone'] ?? '+233 24 157 7555';
$school_phone_link = preg_replace('/[^0-9+]/', '', $school_phone) ?? '';
$school_email = $settings['school_email'] ?? 'gracestandardschool@gmail.com';
$school_website = $settings['school_website'] ?? '';
$hide_legacy_school_contact_links = true;
 

/* ---------------------------------------------------------------------
   Categories + products
--------------------------------------------------------------------- */
$categories = [];
try {
    $catStmt = $pdo->query("SELECT DISTINCT category FROM products WHERE category IS NOT NULL AND is_active = 1 ORDER BY category");
    $categories = $catStmt->fetchAll(PDO::FETCH_COLUMN);
} catch (PDOException $e) {
    error_log('Category fetch error: ' . $e->getMessage());
    $categories = ['Uniforms', 'Textbooks', 'Exercise Books', 'Stationery'];
}

try {
    $stmt = $pdo->query("SELECT id, name, description, price, old_price, image_url, stock, category FROM products WHERE is_active = 1 ORDER BY id DESC");
    $products = $stmt->fetchAll();
} catch (PDOException $e) {
    error_log('Product fetch error: ' . $e->getMessage());
    $products = [];
}

$productsById = [];
foreach ($products as $p) {
    $productsById[$p['id']] = $p;
}

try {
    $shop_classes = $pdo->query("SELECT id, class_name FROM classes ORDER BY class_name ASC")->fetchAll(PDO::FETCH_ASSOC);
} catch (PDOException $e) {
    error_log('Shop class fetch error: ' . $e->getMessage());
    $shop_classes = [];
}

$student_count = 0;
$teacher_count = 0;
$years_of_excellence = max(0, (int) date('Y') - 1997);
try {
    $student_count = (int) $pdo->query("SELECT COUNT(*) FROM students WHERE status = 'active'")->fetchColumn();
    $teacher_count = (int) $pdo->query("SELECT COUNT(*) FROM users WHERE role = 'teacher' AND status = 'active'")->fetchColumn();
} catch (PDOException $e) {
    error_log('Homepage statistics fetch error: ' . $e->getMessage());
}

/* ---------------------------------------------------------------------
   Cart (session based — guest checkout, no account required)
--------------------------------------------------------------------- */
if (!isset($_SESSION['cart']) || !is_array($_SESSION['cart'])) {
    $_SESSION['cart'] = []; // [product_id => qty]
}

$flash = $_SESSION['flash_message'] ?? null;
if ($flash) {
    unset($_SESSION['flash_message']);
}
$order_confirmation = null;

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['action'])) {
    $action = $_POST['action'];

    if ($action === 'lookup_shop_student') {
        header('Content-Type: application/json; charset=utf-8');
        $student_email = trim($_POST['student_email'] ?? '');
        $student_name = trim($_POST['student_name'] ?? '');
        $class_id = filter_input(INPUT_POST, 'class_id', FILTER_VALIDATE_INT) ?: 0;
        if (!filter_var($student_email, FILTER_VALIDATE_EMAIL)) {
            echo json_encode(['success' => false, 'message' => 'Enter a valid parent email first.']);
            exit;
        }
        if ($student_name === '' || $class_id <= 0) {
            $parent_stmt = $pdo->prepare("SELECT father_email, father_contact, mother_email, mother_contact FROM students WHERE status = 'active' AND (LOWER(TRIM(father_email)) = LOWER(TRIM(?)) OR LOWER(TRIM(mother_email)) = LOWER(TRIM(?))) ORDER BY id DESC LIMIT 1");
            $parent_stmt->execute([$student_email, $student_email]);
            $parent = $parent_stmt->fetch(PDO::FETCH_ASSOC);
            if (!$parent) {
                echo json_encode(['success' => false, 'message' => 'No active parent account was found for that email.']);
                exit;
            }
            $normalized_email = strtolower($student_email);
            $contact = strtolower(trim((string) ($parent['father_email'] ?? ''))) === $normalized_email ? ($parent['father_contact'] ?: '') : ($parent['mother_contact'] ?: '');
            echo json_encode(['success' => true, 'parent' => ['email' => $student_email, 'contact' => $contact]]);
            exit;
        }
        $sql = "\n            SELECT s.id, s.admission_number, s.profile_image, s.first_name, s.middle_name, s.last_name, s.class_id, c.class_name,\n                   s.father_name, s.father_contact, s.father_email,\n                   s.mother_name, s.mother_contact, s.mother_email, s.location\n            FROM students s\n            INNER JOIN classes c ON c.id = s.class_id\n            WHERE s.status = 'active'";
        $params = [];
        if ($class_id > 0) {
            $sql .= " AND s.class_id = ?";
            $params[] = $class_id;
        }
        if ($student_name !== '') {
            $sql .= " AND LOWER(TRIM(CONCAT_WS(' ', s.first_name, s.middle_name, s.last_name))) = LOWER(TRIM(?))";
            $params[] = $student_name;
        }
        if ($student_email !== '') {
            $sql .= " AND (LOWER(TRIM(s.father_email)) = LOWER(TRIM(?)) OR LOWER(TRIM(s.mother_email)) = LOWER(TRIM(?)))";
            $params[] = $student_email;
            $params[] = $student_email;
        }
        $sql .= " ORDER BY s.id DESC LIMIT 1";
        $stmt = $pdo->prepare($sql);
        $stmt->execute($params);
        $student = $stmt->fetch(PDO::FETCH_ASSOC);
        if ($student) {
            $student['selected_email'] = $student_email ?: ($student['father_email'] ?: $student['mother_email'] ?: '');
            $selected_email = strtolower(trim($student_email ?: $student['selected_email'] ?: ''));
            $student['selected_contact'] = '';
            if ($selected_email !== '') {
                if (strtolower(trim((string) ($student['father_email'] ?? ''))) === $selected_email) {
                    $student['selected_contact'] = $student['father_contact'] ?: '';
                } elseif (strtolower(trim((string) ($student['mother_email'] ?? ''))) === $selected_email) {
                    $student['selected_contact'] = $student['mother_contact'] ?: '';
                }
            }
            if ($student['selected_contact'] === '') {
                $student['selected_contact'] = $student['father_contact'] ?: $student['mother_contact'] ?: '';
            }
            echo json_encode(['success' => true, 'student' => $student]);
            exit;
        }
        echo json_encode(['success' => false, 'message' => 'No active student match was found for that email, name, and class.']);
        exit;
    }

    if ($action === 'lookup_fee_student') {
        header('Content-Type: application/json; charset=utf-8');
        $student_name = trim($_POST['student_name'] ?? '');
        $class_id = filter_input(INPUT_POST, 'class_id', FILTER_VALIDATE_INT) ?: 0;
        $student_stmt = $pdo->prepare("\n            SELECT s.id, s.admission_number, s.profile_image, s.first_name, s.middle_name, s.last_name,
                   s.class_id, c.class_name, s.father_name, s.father_contact, s.father_email,
                   s.mother_name, s.mother_contact, s.mother_email, s.location,
                   s.payment_amount, s.payment_status
            FROM students s
            INNER JOIN classes c ON c.id = s.class_id
            WHERE s.status = 'active' AND s.class_id = ?
              AND LOWER(TRIM(CONCAT_WS(' ', s.first_name, s.middle_name, s.last_name))) = LOWER(TRIM(?))
            LIMIT 1\n        ");
        $student_stmt->execute([$class_id, $student_name]);
        $student = $student_stmt->fetch(PDO::FETCH_ASSOC);
        if (!$student) {
            echo json_encode(['success' => false, 'message' => 'No active student was found with that name in the selected class.']);
            exit;
        }

        $fee_stmt = $pdo->prepare("\n            SELECT cf.fee_type_id AS id, ft.name, cf.amount,
                                     CASE WHEN LOWER(ft.name) LIKE '%admission%'
                                                            AND ? IN ('paid', 'success')
                                                            AND ? >= cf.amount THEN 1
                                                WHEN EXISTS (SELECT 1 FROM payments p
                                                                         WHERE p.student_id = ? AND p.payment_status = 'success'
                                                                             AND LOWER(TRIM(p.payment_type)) = LOWER(TRIM(ft.name))) THEN 1
                                                ELSE 0 END AS paid
            FROM class_fees cf
            INNER JOIN fee_types ft ON ft.id = cf.fee_type_id AND ft.is_active = 1
            WHERE cf.class_id = ? AND cf.is_active = 1
            ORDER BY ft.name ASC\n        ");
        $fee_stmt->execute([$student['payment_status'], $student['payment_amount'], $student['id'], $class_id]);
        echo json_encode(['success' => true, 'student' => $student, 'fees' => $fee_stmt->fetchAll(PDO::FETCH_ASSOC)]);
        exit;
    }

    if ($action === 'verify_fee_payment') {
        header('Content-Type: application/json; charset=utf-8');
        try {
            $reference = trim($_POST['reference'] ?? '');
            $student_id = filter_input(INPUT_POST, 'student_id', FILTER_VALIDATE_INT) ?: 0;
            $class_id = filter_input(INPUT_POST, 'class_id', FILTER_VALIDATE_INT) ?: 0;
            $fee_type_ids = json_decode($_POST['fee_type_ids'] ?? '[]', true);
            if (!is_array($fee_type_ids)) $fee_type_ids = [];
            $fee_type_ids = array_values(array_unique(array_filter(array_map('intval', $fee_type_ids))));
            if (!$reference || !$student_id || !$class_id || !$fee_type_ids) {
                throw new Exception('Select at least one fee before making payment.');
            }

            $student_stmt = $pdo->prepare("\n                SELECT s.id, s.first_name, s.middle_name, s.last_name, s.admission_number,
                       s.payment_amount, s.payment_status, c.class_name
                FROM students s
                INNER JOIN classes c ON c.id = s.class_id
                WHERE s.id = ? AND s.class_id = ? AND s.status = 'active'
                LIMIT 1\n            ");
            $student_stmt->execute([$student_id, $class_id]);
            $student = $student_stmt->fetch(PDO::FETCH_ASSOC);
            if (!$student) throw new Exception('The selected student is not available.');

            $existing_payment_stmt = $pdo->prepare("SELECT COUNT(*) FROM payments WHERE student_id = ? AND payment_reference = ? AND payment_status = 'success'");
            $existing_payment_stmt->execute([$student_id, $reference]);
            if ((int) $existing_payment_stmt->fetchColumn() > 0) {
                echo json_encode(['success' => true, 'message' => 'This Paystack payment was already recorded.']);
                exit;
            }

            $fee_placeholders = implode(',', array_fill(0, count($fee_type_ids), '?'));
            $fee_stmt = $pdo->prepare("\n                SELECT ft.id, ft.name, cf.amount,
                       CASE WHEN LOWER(ft.name) LIKE '%admission%'
                                  AND ? IN ('paid', 'success') AND ? >= cf.amount THEN 1
                            WHEN EXISTS (SELECT 1 FROM payments p
                                         WHERE p.student_id = ? AND p.payment_status = 'success'
                                           AND LOWER(TRIM(p.payment_type)) = LOWER(TRIM(ft.name))) THEN 1
                            ELSE 0 END AS paid
                FROM students s
                INNER JOIN class_fees cf ON cf.class_id = s.class_id AND cf.is_active = 1
                INNER JOIN fee_types ft ON ft.id = cf.fee_type_id AND ft.is_active = 1
                WHERE s.id = ? AND s.class_id = ? AND s.status = 'active' AND ft.id IN ($fee_placeholders)
                ORDER BY ft.name ASC\n            ");
            $fee_stmt->execute(array_merge([
                $student['payment_status'], $student['payment_amount'], $student_id,
                $student_id, $class_id
            ], $fee_type_ids));
            $fees = $fee_stmt->fetchAll(PDO::FETCH_ASSOC);
            if (count($fees) !== count($fee_type_ids)) throw new Exception('One or more selected fees are not available for this class.');
            foreach ($fees as $fee) {
                if ((int) $fee['paid'] === 1) throw new Exception($fee['name'] . ' has already been paid for this student.');
            }
            $expected_amount = array_sum(array_map(static fn ($fee): float => (float) $fee['amount'], $fees));

            $paystack_config = require __DIR__ . '/db/paystack.php';
            $curl = curl_init('https://api.paystack.co/transaction/verify/' . rawurlencode($reference));
            curl_setopt_array($curl, [
                CURLOPT_RETURNTRANSFER => true,
                CURLOPT_HTTPHEADER => ['Authorization: Bearer ' . $paystack_config['secret_key'], 'Cache-Control: no-cache']
            ]);
            $response = curl_exec($curl);
            $curl_error = curl_error($curl);
            curl_close($curl);
            if ($curl_error) throw new Exception('Could not connect to Paystack.');
            $result = json_decode($response, true);
            if (!$result || empty($result['status']) || ($result['data']['status'] ?? '') !== 'success') {
                throw new Exception('Paystack payment was not successful.');
            }
            $paid_amount = ((float) $result['data']['amount']) / 100;
            if (abs($paid_amount - $expected_amount) > 0.009) throw new Exception('The payment amount does not match the selected fees.');

            $pdo->beginTransaction();
            $payment_stmt = $pdo->prepare("INSERT INTO payments (student_id, amount, payment_type, payment_reference, payment_status) VALUES (?, ?, ?, ?, 'success')");
            foreach ($fees as $index => $fee) {
                $stored_reference = $index === 0 ? $reference : $reference . '-fee-' . $fee['id'];
                $payment_stmt->execute([$student_id, $fee['amount'], $fee['name'], $stored_reference]);
            }
            $pdo->commit();

            try {
                $email_config = require __DIR__ . '/db/email.php';
                $student_name = trim(implode(' ', array_filter([$student['first_name'], $student['middle_name'], $student['last_name']])));
                $fee_lines = '';
                foreach ($fees as $fee) {
                    $fee_lines .= '<li>' . htmlspecialchars($fee['name'], ENT_QUOTES, 'UTF-8') . ': GH₵ ' . number_format((float) $fee['amount'], 2) . '</li>';
                }
                $mailer = new PHPMailer\PHPMailer\PHPMailer(true);
                $mailer->isSMTP();
                $mailer->Host = trim($email_config['smtp_host'] ?? 'smtp.gmail.com');
                $mailer->SMTPAuth = true;
                $mailer->Username = trim($email_config['smtp_username'] ?? '');
                $mailer->Password = trim($email_config['smtp_password'] ?? '');
                $mailer->SMTPSecure = strtolower($email_config['smtp_secure'] ?? 'ssl') === 'ssl' ? PHPMailer\PHPMailer\PHPMailer::ENCRYPTION_SMTPS : PHPMailer\PHPMailer\PHPMailer::ENCRYPTION_STARTTLS;
                $mailer->Port = (int) ($email_config['smtp_port'] ?? 465);
                $mailer->CharSet = 'UTF-8';
                $mailer->setFrom($email_config['from_email'] ?? $mailer->Username, $email_config['from_name'] ?? 'NKUM A.W.M.A \'B\' Basic School');
                $mailer->addAddress($school_email ?: ($email_config['from_email'] ?? $mailer->Username));
                $mailer->Subject = 'Official Fee Payment Receipt - ' . $student_name;
                $mailer->isHTML(true);
                $mailer->Body = '<div style="max-width:680px;margin:0 auto;padding:30px;border:1px solid #cfd8e3;font-family:Georgia,serif;color:#202a33;line-height:1.7"><h2 style="color:#1f4e79;margin:0">NKUM A.W.M.A \'B\' Basic School</h2><p>P.O. Box 21, Agona Bobikuma<br>Date: ' . date('d F Y') . '</p><hr><p>Dear Admissions and Finance Office,</p><p><strong>Subject: Official Fee Payment Receipt</strong></p><p>This is to confirm that payment has been successfully received for the following student.</p><p><strong>Student:</strong> ' . htmlspecialchars($student_name, ENT_QUOTES, 'UTF-8') . '<br><strong>Class:</strong> ' . htmlspecialchars($student['class_name'], ENT_QUOTES, 'UTF-8') . '<br><strong>Reference:</strong> ' . htmlspecialchars($reference, ENT_QUOTES, 'UTF-8') . '</p><ul>' . $fee_lines . '</ul><p><strong>Total Paid: GH₵ ' . number_format($expected_amount, 2) . '</strong></p><p>Yours faithfully,<br><strong>Finance Office</strong><br>NKUM A.W.M.A \'B\' Basic School</p></div>';
                $mailer->AltBody = "NKUM A.W.M.A 'B' Basic School\nP.O. Box 21, Agona Bobikuma\nDate: " . date('d F Y') . "\n\nDear Admissions and Finance Office,\n\nSubject: Official Fee Payment Receipt\n\nPayment has been successfully received.\nStudent: {$student_name}\nClass: {$student['class_name']}\nReference: {$reference}\nFees:\n{$fee_lines}\nTotal Paid: GH₵ " . number_format($expected_amount, 2) . "\n\nYours faithfully,\nFinance Office\nNKUM A.W.M.A 'B' Basic School";
                $mailer->send();
            } catch (Throwable $email_error) {
                error_log('School fee payment email failed: ' . $email_error->getMessage());
            }
            try {
                send_arkesel_sms([$school_phone], 'NKUM A.W.M.A \'B\' Basic School - OFFICIAL PAYMENT NOTICE. Payment received for ' . $student_name . '. Class: ' . $student['class_name'] . '. Reference: ' . $reference . '. Total: GH₵ ' . number_format($expected_amount, 2) . '. Finance Office.');
            } catch (Throwable $sms_error) {
                error_log('School fee payment SMS failed: ' . $sms_error->getMessage());
            }
            echo json_encode(['success' => true, 'message' => 'Selected fees payment completed successfully.']);
        } catch (Throwable $error) {
            echo json_encode(['success' => false, 'message' => $error->getMessage()]);
        }
        exit;
    }

    if ($action === 'verify_shop_payment') {
        header('Content-Type: application/json; charset=utf-8');
        try {
            $reference = trim($_POST['reference'] ?? '');
            $student_id = filter_input(INPUT_POST, 'student_id', FILTER_VALIDATE_INT) ?: 0;
            $class_id = filter_input(INPUT_POST, 'class_id', FILTER_VALIDATE_INT) ?: 0;
            $recipient_note = trim($_POST['recipient_note'] ?? '');
            $customer_email = trim($_POST['customer_email'] ?? '');
            $customer_phone = trim($_POST['phone'] ?? '');
            $customer_address = trim($_POST['address'] ?? '');
            if (!$reference) throw new Exception('Payment reference is missing.');
            if (!$recipient_note) throw new Exception('Please specify who will receive the order.');
            $existing_order_stmt = $pdo->prepare("SELECT order_number FROM shop_orders WHERE payment_reference = ? LIMIT 1");
            $existing_order_stmt->execute([$reference]);
            $existing_order = $existing_order_stmt->fetchColumn();
            if ($existing_order) {
                $_SESSION['cart'] = [];
                echo json_encode(['success' => true, 'order_number' => $existing_order, 'cart_count' => 0, 'cart_subtotal' => 0, 'cart_items' => []]);
                exit;
            }
            $student_stmt = $pdo->prepare("\n                SELECT s.id, s.admission_number, s.profile_image, s.first_name, s.middle_name, s.last_name, s.class_id, c.class_name,\n                       s.father_name, s.father_contact, s.father_email,\n                       s.mother_name, s.mother_contact, s.mother_email, s.location\n                FROM students s\n                INNER JOIN classes c ON c.id = s.class_id\n                WHERE s.id = ? AND s.class_id = ? AND s.status = 'active'\n                LIMIT 1\n            ");
            $student_stmt->execute([$student_id, $class_id]);
            $student = $student_stmt->fetch(PDO::FETCH_ASSOC);
            if (!$student) throw new Exception('Please select a valid active student and class.');
            $name = trim(implode(' ', array_filter([$student['first_name'], $student['middle_name'], $student['last_name']])));
            $email = filter_var($customer_email, FILTER_VALIDATE_EMAIL) ? $customer_email : (filter_var($student['father_email'], FILTER_VALIDATE_EMAIL) ? $student['father_email'] : $student['mother_email']);
            $phone = $customer_phone ?: ($student['father_contact'] ?: $student['mother_contact']);
            $address = $customer_address ?: $student['location'];
            $payment_cart_items = cart_items($productsById);
            if (!$reference || !$name || !filter_var($email, FILTER_VALIDATE_EMAIL) || !$phone || !$address || empty($payment_cart_items)) {
                throw new Exception('Complete your details and cart before payment.');
            }

            $cart_ids = array_map(static fn ($item): int => (int) $item['product']['id'], $payment_cart_items);
            $cart_placeholders = implode(',', array_fill(0, count($cart_ids), '?'));
            $current_products_stmt = $pdo->prepare("SELECT id, name, price, stock, image_url FROM products WHERE id IN ($cart_placeholders) AND is_active = 1");
            $current_products_stmt->execute($cart_ids);
            $current_products = [];
            foreach ($current_products_stmt->fetchAll(PDO::FETCH_ASSOC) as $product) $current_products[(int) $product['id']] = $product;
            $payment_cart_total = 0;
            foreach ($payment_cart_items as &$cart_item) {
                $product_id = (int) $cart_item['product']['id'];
                $current_product = $current_products[$product_id] ?? null;
                if (!$current_product || (int) $current_product['stock'] < (int) $cart_item['qty']) throw new Exception('One product is no longer available in the requested quantity.');
                $cart_item['product'] = array_merge($cart_item['product'], $current_product);
                $cart_item['line_total'] = (float) $current_product['price'] * (int) $cart_item['qty'];
                $payment_cart_total += $cart_item['line_total'];
            }
            unset($cart_item); 
 
            $paystack_config = require __DIR__ . '/db/paystack.php';
            $curl = curl_init('https://api.paystack.co/transaction/verify/' . rawurlencode($reference));
            curl_setopt_array($curl, [
                CURLOPT_RETURNTRANSFER => true,
                CURLOPT_HTTPHEADER => ['Authorization: Bearer ' . $paystack_config['secret_key'], 'Cache-Control: no-cache']
            ]);
            $response = curl_exec($curl);
            $curl_error = curl_error($curl);
            curl_close($curl);
            if ($curl_error) throw new Exception('Could not verify the Paystack payment.');
            $result = json_decode($response, true);
            if (!$result || empty($result['status']) || ($result['data']['status'] ?? '') !== 'success') {
                throw new Exception('Paystack payment was not successful.');
            }

            $paid_amount = ((float) $result['data']['amount']) / 100;
            $expected_amount = (float) $payment_cart_total;
            if ($paid_amount < $expected_amount) throw new Exception('The payment amount is less than the cart total.');

            $pdo->beginTransaction();
            $order_number = 'GSS-' . date('Ymd') . '-' . strtoupper(substr(bin2hex(random_bytes(5)), 0, 8));
            $stmt = $pdo->prepare("INSERT INTO shop_orders (order_number, customer_name, student_id, class_id, admission_number, student_profile_image, customer_email, phone, address, recipient_note, total_amount, payment_method, payment_reference, payment_status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'Paystack', ?, 'success')");
            $stmt->execute([$order_number, $name, $student['id'], $student['class_id'], $student['admission_number'], $student['profile_image'], $email, $phone, $address, $recipient_note ?: null, $expected_amount, $reference]);
            $order_id = (int) $pdo->lastInsertId();
            $item_stmt = $pdo->prepare('INSERT INTO shop_order_items (order_id, product_id, quantity, unit_price) VALUES (?, ?, ?, ?)');
            $stock_stmt = $pdo->prepare('UPDATE products SET stock = stock - ? WHERE id = ? AND stock >= ? AND is_active = 1');
            foreach ($payment_cart_items as $item) {
                $item_stmt->execute([$order_id, $item['product']['id'], $item['qty'], $item['product']['price']]);
                $stock_stmt->execute([$item['qty'], $item['product']['id'], $item['qty']]);
                if ($stock_stmt->rowCount() === 0) throw new Exception('One product is no longer available in the requested quantity.');
            }
            $pdo->commit();
            $_SESSION['cart'] = [];
            $email_sent = send_shop_payment_notifications($pdo, $student, [
                'order_number' => $order_number,
                'payment_reference' => $reference,
                'recipient_note' => $recipient_note,
                'total_amount' => $expected_amount
            ], $payment_cart_items, $school_email, $school_phone);
            $stock_updates = [];
            $updated_products_stmt = $pdo->prepare("SELECT id, stock FROM products WHERE id IN ($cart_placeholders)");
            $updated_products_stmt->execute($cart_ids);
            foreach ($updated_products_stmt->fetchAll(PDO::FETCH_ASSOC) as $product) $stock_updates[(int) $product['id']] = (int) $product['stock'];
            echo json_encode(['success' => true, 'order_number' => $order_number, 'email_sent' => $email_sent, 'cart_count' => 0, 'cart_subtotal' => 0, 'cart_items' => [], 'stock_updates' => $stock_updates]);
        } catch (Throwable $error) {
            if ($pdo->inTransaction()) $pdo->rollBack();
            echo json_encode(['success' => false, 'message' => $error->getMessage()]);
        }
        exit;
    }

    if ($action === 'add_to_cart') {
        $id = (int)($_POST['product_id'] ?? 0);
        if (isset($productsById[$id]) && $productsById[$id]['stock'] > 0) {
            $_SESSION['cart'][$id] = min(($_SESSION['cart'][$id] ?? 0) + 1, (int) $productsById[$id]['stock']);
            $flash = htmlspecialchars($productsById[$id]['name']) . ' added to cart.';
        }
    } elseif ($action === 'remove_from_cart') {
        $id = (int)($_POST['product_id'] ?? 0);
        unset($_SESSION['cart'][$id]);
    } elseif ($action === 'update_cart') {
        foreach ($_POST['qty'] ?? [] as $id => $qty) {
            $id = (int)$id;
            $qty = (int)$qty;
            if ($qty <= 0) unset($_SESSION['cart'][$id]);
            elseif (isset($productsById[$id])) {
                $available_quantity = min($qty, (int) $productsById[$id]['stock']);
                if ($available_quantity > 0) $_SESSION['cart'][$id] = $available_quantity;
                else unset($_SESSION['cart'][$id]);
            }
        }
    } elseif ($action === 'checkout') {
        $name = trim($_POST['customer_name'] ?? '');
        $phone = trim($_POST['phone'] ?? '');
        $address = trim($_POST['address'] ?? '');
        $payment = trim($_POST['payment_method'] ?? '');

        if ($payment !== 'Paystack') {
            $flash = 'Shop payment must be completed through Paystack.';
        } elseif ($name && $phone && $address && !empty($_SESSION['cart'])) {
            $flash = 'Please use the Paystack checkout button to complete your payment.';
        } else {
            $flash = 'Please complete all fields before placing your order.';
        }
    }

    if (!empty($_POST['ajax'])) {
        header('Content-Type: application/json');
        $current_items = cart_items($productsById);
        echo json_encode([
            'success' => true,
            'cart_count' => array_sum($_SESSION['cart']),
            'cart_subtotal' => array_sum(array_column($current_items, 'line_total')),
            'cart_items' => array_map(static fn ($item): array => [
                'id' => (int) $item['product']['id'],
                'name' => $item['product']['name'],
                'image_url' => $item['product']['image_url'],
                'price' => (float) $item['product']['price'],
                'stock' => (int) $item['product']['stock'],
                'qty' => (int) $item['qty'],
                'line_total' => (float) $item['line_total']
            ], $current_items),
            'flash' => $flash
        ]);
        exit;
    }
}

function cart_items($productsById) {
    $items = [];
    foreach ($_SESSION['cart'] as $id => $qty) {
        if (isset($productsById[$id])) {
            $p = $productsById[$id];
            $items[] = ['product' => $p, 'qty' => $qty, 'line_total' => $p['price'] * $qty];
        }
    }
    return $items;
}

function normalize_sms_number(string $phone): ?string
{
    $digits = preg_replace('/\D+/', '', trim($phone));
    if ($digits === '') return null;
    if (str_starts_with($digits, '0')) $digits = '233' . substr($digits, 1);
    return str_starts_with($digits, '233') && strlen($digits) === 12 ? $digits : null;
}

function send_arkesel_sms(array $phone_numbers, string $message): int
{
    $config_path = __DIR__ . '/staff/includes/sms.php';
    if (!is_file($config_path)) throw new Exception('SMS configuration not found.');
    $config = require $config_path;
    $api_key = trim($config['api_key'] ?? '');
    $sender_id = trim($config['sender_id'] ?? '');
    $endpoint = trim($config['endpoint'] ?? '');
    if ($api_key === '' || $sender_id === '' || $endpoint === '') throw new Exception('SMS configuration is incomplete.');

    $recipients = [];
    foreach ($phone_numbers as $phone) {
        $number = normalize_sms_number((string) $phone);
        if ($number) $recipients[$number] = $number;
    }
    $recipients = array_values($recipients);
    if (!$recipients) return 0;

    $curl = curl_init($endpoint);
    curl_setopt_array($curl, [
        CURLOPT_POST => true,
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_TIMEOUT => 30,
        CURLOPT_HTTPHEADER => ['Content-Type: application/json', 'Accept: application/json', 'api-key: ' . $api_key],
        CURLOPT_POSTFIELDS => json_encode(['recipients' => $recipients, 'sender' => $sender_id, 'message' => $message], JSON_UNESCAPED_UNICODE | JSON_THROW_ON_ERROR),
    ]);
    $response = curl_exec($curl);
    $curl_error = curl_error($curl);
    $status_code = (int) curl_getinfo($curl, CURLINFO_HTTP_CODE);
    curl_close($curl);
    if ($response === false || $curl_error) throw new Exception('SMS provider connection failed.');
    $decoded = json_decode($response, true);
    if ($status_code < 200 || $status_code >= 300 || (isset($decoded['status']) && strtolower((string) $decoded['status']) !== 'success')) throw new Exception('SMS provider rejected the message.');
    return count($recipients);
}

function send_shop_payment_notifications(PDO $pdo, array $student, array $order, array $items, string $school_email, string $school_phone): bool
{
    try {
        $config_path = __DIR__ . '/db/email.php';
        if (!is_file($config_path)) {
            error_log('Shop payment email configuration not found.');
            return false;
        }
        $config = require $config_path;

        $teacher_stmt = $pdo->prepare("SELECT u.full_name, u.email, u.contact FROM classes c INNER JOIN users u ON u.id = c.teacher_id AND u.role = 'teacher' AND u.status = 'active' WHERE c.id = ? LIMIT 1");
        $teacher_stmt->execute([$student['class_id']]);
        $teacher = $teacher_stmt->fetch(PDO::FETCH_ASSOC);

        $recipients = [];
        foreach ([$school_email, $student['father_email'], $student['mother_email'], $order['customer_email'] ?? '', $teacher['email'] ?? ''] as $email) {
            if (filter_var($email, FILTER_VALIDATE_EMAIL) && !empty($email)) {
                $recipients[strtolower($email)] = $email;
            }
        }
        $phone_numbers = [$student['father_contact'] ?? '', $student['mother_contact'] ?? '', $teacher['contact'] ?? '', $school_phone];
        if (!$recipients && !array_filter($phone_numbers)) return false;

        $student_name = trim(implode(' ', array_filter([$student['first_name'], $student['middle_name'], $student['last_name']])));
        $escape = static fn ($value): string => htmlspecialchars((string) ($value ?? 'Not provided'), ENT_QUOTES, 'UTF-8');
        $items_html = '';
        $items_text = '';
        foreach ($items as $item) {
            $line_total = (float) $item['line_total'];
            $items_html .= '<tr><td>' . $escape($item['product']['name']) . '</td><td>' . (int) $item['qty'] . '</td><td>GH₵ ' . number_format((float) $item['product']['price'], 2) . '</td><td>GH₵ ' . number_format($line_total, 2) . '</td></tr>';
            $items_text .= $item['product']['name'] . ' x ' . (int) $item['qty'] . ' = GH₵ ' . number_format($line_total, 2) . "\n";
        }

        $body = '<!doctype html><html><body style="font-family:Georgia,serif;color:#202a33;line-height:1.7"><div style="max-width:760px;margin:0 auto;padding:30px;border:1px solid #cfd8e3">'
            . '<h2 style="color:#1f4e79;margin:0">NKUM A.W.M.A \'B\' Basic School</h2><p>P.O. Box 21, Agona Bobikuma<br>Date: ' . date('d F Y') . '</p><hr><p>Dear School Administration,</p><p><strong>Subject: Official School Shop Purchase Receipt</strong></p><p>A parent has successfully completed a school shop purchase for the following student.</p>'
            . '<table cellpadding="6" cellspacing="0" border="1" style="border-collapse:collapse;border-color:#ddd">'
            . '<tr><td><strong>Student</strong></td><td>' . $escape($student_name) . '</td></tr>'
            . '<tr><td><strong>Student ID</strong></td><td>' . $escape($student['admission_number']) . '</td></tr>'
            . '<tr><td><strong>Class</strong></td><td>' . $escape($student['class_name']) . '</td></tr>'
            . '<tr><td><strong>Father</strong></td><td>' . $escape($student['father_name']) . ' · ' . $escape($student['father_contact']) . ' · ' . $escape($student['father_email']) . '</td></tr>'
            . '<tr><td><strong>Mother</strong></td><td>' . $escape($student['mother_name']) . ' · ' . $escape($student['mother_contact']) . ' · ' . $escape($student['mother_email']) . '</td></tr>'
            . '<tr><td><strong>Location</strong></td><td>' . $escape($student['location']) . '</td></tr>'
            . '<tr><td><strong>Recipient Note</strong></td><td>' . $escape($order['recipient_note']) . '</td></tr>'
            . '<tr><td><strong>Order</strong></td><td>' . $escape($order['order_number']) . '</td></tr>'
            . '<tr><td><strong>Payment Reference</strong></td><td>' . $escape($order['payment_reference']) . '</td></tr>'
            . '</table><h3>Items</h3><table cellpadding="6" cellspacing="0" border="1" style="border-collapse:collapse;border-color:#ddd"><tr><th>Product</th><th>Qty</th><th>Unit Price</th><th>Total</th></tr>' . $items_html . '</table>'
            . '<p><strong>Total Paid: GH₵ ' . number_format((float) $order['total_amount'], 2) . '</strong></p><p>Yours faithfully,<br><strong>School Shop</strong><br>NKUM A.W.M.A \'B\' Basic School</p></div></body></html>';
        $school_alt_body = "NKUM A.W.M.A 'B' Basic School\nP.O. Box 21, Agona Bobikuma\nDate: " . date('d F Y') . "\n\nDear School Administration,\n\nSubject: Official School Shop Purchase Receipt\n\nA parent completed a school shop purchase.\nStudent: {$student_name}\nStudent ID: {$student['admission_number']}\nClass: {$student['class_name']}\nOrder: {$order['order_number']}\nPayment Reference: {$order['payment_reference']}\n\nItems:\n{$items_text}Total Paid: GH₵ " . number_format((float) $order['total_amount'], 2) . "\n\nYours faithfully,\nSchool Shop\nNKUM A.W.M.A 'B' Basic School";
        $parent_body = '<!doctype html><html><body style="font-family:Georgia,serif;color:#202a33;line-height:1.7"><div style="max-width:720px;margin:0 auto;padding:30px;border:1px solid #cfd8e3">'
            . '<h2 style="color:#1f4e79;margin:0">NKUM A.W.M.A \'B\' Basic School</h2><p>P.O. Box 21, Agona Bobikuma<br>Date: ' . date('d F Y') . '</p><hr><p>Dear Parent/Guardian,</p><p><strong>Subject: Official School Shop Purchase Receipt</strong></p><p>This letter confirms that your payment and purchase for your child have been received.</p>'
            . '<p><strong>Child:</strong> ' . $escape($student_name) . '<br><strong>Class:</strong> ' . $escape($student['class_name']) . '<br><strong>Order:</strong> ' . $escape($order['order_number']) . '</p>'
            . '<h3>Items Bought</h3><table cellpadding="6" cellspacing="0" border="1" style="border-collapse:collapse;border-color:#ddd"><tr><th>Product</th><th>Qty</th><th>Unit Price</th><th>Total</th></tr>' . $items_html . '</table>'
            . '<p><strong>Total Paid: GH₵ ' . number_format((float) $order['total_amount'], 2) . '</strong></p><p>Thank you for using the NKUM A.W.M.A \'B\' Basic School shop.</p><p>Yours faithfully,<br><strong>School Shop</strong><br>NKUM A.W.M.A \'B\' Basic School</p></div></body></html>';
        $parent_alt_body = "NKUM A.W.M.A 'B' Basic School\nP.O. Box 21, Agona Bobikuma\nDate: " . date('d F Y') . "\n\nDear Parent/Guardian,\n\nSubject: Official School Shop Purchase Receipt\n\nYour payment and purchase for your child have been received.\nChild: {$student_name}\nClass: {$student['class_name']}\nOrder: {$order['order_number']}\n\nItems:\n{$items_text}Total Paid: GH₵ " . number_format((float) $order['total_amount'], 2) . "\n\nYours faithfully,\nSchool Shop\nNKUM A.W.M.A 'B' Basic School";

        $sent_count = 0;
        foreach ($recipients as $recipient) {
            $mailer = new PHPMailer\PHPMailer\PHPMailer(true);
            $mailer->isSMTP();
            $mailer->Host = trim($config['smtp_host'] ?? 'smtp.gmail.com');
            $mailer->SMTPAuth = true;
            $mailer->Username = trim($config['smtp_username'] ?? '');
            $mailer->Password = trim($config['smtp_password'] ?? '');
            $mailer->CharSet = 'UTF-8';
            $mailer->SMTPSecure = strtolower($config['smtp_secure'] ?? 'ssl') === 'ssl' ? PHPMailer\PHPMailer\PHPMailer::ENCRYPTION_SMTPS : PHPMailer\PHPMailer\PHPMailer::ENCRYPTION_STARTTLS;
            $mailer->Port = (int) ($config['smtp_port'] ?? 465);
            $mailer->setFrom($config['from_email'] ?? $mailer->Username, $config['from_name'] ?? 'NKUM A.W.M.A \'B\' Basic School');
            if (filter_var($config['reply_to_email'] ?? '', FILTER_VALIDATE_EMAIL)) {
                $mailer->addReplyTo($config['reply_to_email'], $config['reply_to_name'] ?? 'NKUM A.W.M.A \'B\' Basic School');
            }
            $mailer->addAddress($recipient);
            $mailer->Subject = 'Shop Payment Received - ' . $student_name . ' - ' . $order['order_number'];
            $mailer->isHTML(true);
            $is_school_recipient = strtolower($recipient) === strtolower($school_email);
            $mailer->Body = $is_school_recipient ? $body : $parent_body;
            $mailer->AltBody = $is_school_recipient ? $school_alt_body : $parent_alt_body;
            if (!empty($student['profile_image'])) {
                $profile_path = __DIR__ . DIRECTORY_SEPARATOR . str_replace(['/', '\\'], DIRECTORY_SEPARATOR, ltrim($student['profile_image'], '/\\'));
                if (is_file($profile_path)) $mailer->addAttachment($profile_path, 'student-profile');
            }
            $mailer->send();
            $sent_count++;
        }
        $items_sms = '';
        foreach ($items as $item) {
            $items_sms .= $item['product']['name'] . ' x ' . (int) $item['qty'] . ' = GH₵ ' . number_format((float) $item['line_total'], 2) . '; ';
        }
        $shop_details_sms = "Student: {$student_name}\nClass: {$student['class_name']}\nOrder: {$order['order_number']}\nPayment Ref: {$order['payment_reference']}\nItems: {$items_sms}\nTotal Paid: GH₵ " . number_format((float) $order['total_amount'], 2) . "\nRecipient Note: " . ($order['recipient_note'] ?: 'None');

        $sms_notifications = [
            'school' => [
                'phone' => $school_phone,
                'message' => "NKUM A.W.M.A 'B' Basic School\nOFFICIAL SHOP PAYMENT NOTICE\n\n{$shop_details_sms}\nFather: " . ($student['father_name'] ?? 'Not provided') . " - " . ($student['father_contact'] ?? 'Not provided') . "\nMother: " . ($student['mother_name'] ?? 'Not provided') . " - " . ($student['mother_contact'] ?? 'Not provided') . "\n\nSchool Shop"
            ],
            'teacher' => [
                'phone' => $teacher['contact'] ?? '',
                'message' => "NKUM A.W.M.A 'B' Basic School\nOFFICIAL CLASS SHOP NOTICE\n\n{$shop_details_sms}\nParent contacts:\nFather: " . ($student['father_contact'] ?? 'Not provided') . "\nMother: " . ($student['mother_contact'] ?? 'Not provided') . "\n\nSchool Shop"
            ],
            'father' => [
                'phone' => $student['father_contact'] ?? '',
                'message' => "NKUM A.W.M.A 'B' Basic School\n\nDear " . ($student['father_name'] ?? 'Parent') . ",\n\nOFFICIAL SHOP PAYMENT RECEIPT\n\nYour school shop payment for {$student_name} was received successfully.\n\n{$shop_details_sms}\nThank you for shopping with NKUM A.W.M.A 'B' Basic School.\n\nSchool Shop"
            ],
            'mother' => [
                'phone' => $student['mother_contact'] ?? '',
                'message' => "NKUM A.W.M.A 'B' Basic School\n\nDear " . ($student['mother_name'] ?? 'Parent') . ",\n\nOFFICIAL SHOP PAYMENT RECEIPT\n\nYour school shop payment for {$student_name} was received successfully.\n\n{$shop_details_sms}\nThank you for shopping with NKUM A.W.M.A 'B' Basic School.\n\nSchool Shop"
            ]
        ];

        foreach ($sms_notifications as $notification) {
            if (trim((string) $notification['phone']) === '') continue;
            try {
                send_arkesel_sms([$notification['phone']], $notification['message']);
            } catch (Throwable $sms_error) {
                error_log('Shop payment SMS failed: ' . $sms_error->getMessage());
            }
        }
        return $sent_count > 0;
    } catch (Throwable $error) {
        error_log(sprintf(
            'Shop payment notification failed: %s (Host: %s, Port: %s)',
            $error->getMessage(),
            $config['smtp_host'] ?? 'not configured',
            $config['smtp_port'] ?? 'not configured'
        ));
        return false;
    }
}
 
$cartItems = cart_items($productsById);
$cartCount = array_sum($_SESSION['cart']);
$cartSubtotal = array_sum(array_column($cartItems, 'line_total'));

if (!$show_school_portal):
    $login_error = $_SESSION['login_error'] ?? $_SESSION['staff_login_error'] ?? $_SESSION['parent_login_error'] ?? null;
    $login_role = trim((string) ($_GET['role'] ?? ''));
    $selected_parent_tab = $login_role === 'parent';
    unset($_SESSION['login_error'], $_SESSION['staff_login_error'], $_SESSION['parent_login_error']);
?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="Sign in to the NKUM A.W.M.A 'B' Basic School portal in Agona Nkum, Ghana.">
    <meta name="theme-color" content="#3B2418">
    <title>NKUM A.W.M.A 'B' BASIC SCHOOL | Sign in</title>
    <link rel="icon" type="image/png" href="assets/images/favicon.png">
    <link rel="apple-touch-icon" href="assets/images/favicon.png">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Manrope:wght@700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            color-scheme: light;
            --ink: #292522;
            --muted: #766f68;
            --line: #e6ded2;
            --paper: #faf8f4;
            --coffee: #3b2418;
            --coffee-dark: #2b1911;
            --gold: #c49a50;
            --error-bg: #fff1ef;
            --error-text: #9c2f25;
        }

        * { box-sizing: border-box; }

        body {
            margin: 0;
            min-width: 0;
            min-height: 100vh;
            min-height: 100svh;
            color: var(--ink);
            background: var(--paper);
            font-family: 'DM Sans', Arial, sans-serif;
        }

        button, input { font: inherit; }
        button:focus-visible, a:focus-visible, input:focus-visible {
            outline: 3px solid rgba(196, 154, 80, .55);
            outline-offset: 3px;
        }

        .login-page {
            display: grid;
            grid-template-columns: minmax(0, 1fr) minmax(0, 1fr);
            position: relative;
            width: 100%;
            height: 100vh;
            height: 100svh;
            overflow: hidden;
            background: var(--paper);
        }

        .photo-panel {
            position: relative;
            min-height: 100%;
            overflow: hidden;
            background: var(--coffee);
        }

        .photo-panel-image {
            position: absolute;
            z-index: 0;
            inset: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            object-position: center top;
        }

        .photo-panel::after {
            position: absolute;
            z-index: 1;
            inset: 0;
            background: linear-gradient(180deg, rgba(28, 17, 12, .02) 45%, rgba(28, 17, 12, .28) 100%);
            content: '';
        }

        .form-panel {
            position: relative;
            z-index: 3;
            display: flex;
            align-items: center;
            justify-content: center;
            width: 100%;
            height: 100%;
            min-height: 100%;
            padding: clamp(24px, 5vw, 64px);
            background: var(--paper);
        }

        .login-card {
            width: min(100%, 456px);
            padding: clamp(26px, 3vw, 38px);
            border: 1px solid var(--line);
            border-radius: 20px;
            background: #fff;
            box-shadow: 0 24px 70px rgba(59, 36, 24, .12);
            animation: rise .55s ease both;
        }

        .school-logo {
            display: block;
            width: clamp(78px, 9vw, 98px);
            height: auto;
            margin: 0 auto 12px;
            object-fit: contain;
        }

        .school-name {
            max-width: 100%;
            margin: 0 auto 18px;
            color: var(--coffee);
            font-family: Manrope, sans-serif;
            font-size: 15px;
            font-weight: 800;
            letter-spacing: .035em;
            line-height: 1.35;
            text-align: center;
        }

        .login-tabs {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 5px;
            margin-bottom: 19px;
            padding: 4px;
            border: 1px solid var(--line);
            border-radius: 10px;
            background: #f8f5ef;
        }

        .login-tab {
            min-height: 38px;
            padding: 9px 12px;
            color: var(--muted);
            border: 0;
            border-radius: 7px;
            background: transparent;
            cursor: pointer;
            font-size: 13px;
            font-weight: 700;
            transition: color .18s ease, background .18s ease, box-shadow .18s ease;
        }

        .login-tab[aria-selected="true"] {
            color: var(--coffee);
            background: #fff;
            box-shadow: 0 2px 8px rgba(59, 36, 24, .10);
        }

        .login-panel h1 {
            margin: 0 0 4px;
            color: var(--coffee);
            font-family: Manrope, sans-serif;
            font-size: 19px;
            font-weight: 800;
        }

        .login-intro {
            margin: 0 0 16px;
            color: var(--muted);
            font-size: 13px;
            line-height: 1.55;
        }

        .notice {
            margin: 0 0 18px;
            padding: 11px 13px;
            color: var(--error-text);
            border: 1px solid #f0c4bd;
            border-radius: 8px;
            background: var(--error-bg);
            font-size: 13px;
            line-height: 1.45;
        }

        .field { margin-bottom: 13px; }

        .field label {
            display: block;
            margin-bottom: 5px;
            color: #514840;
            font-size: 12px;
            font-weight: 700;
        }

        .field input {
            width: 100%;
            min-height: 46px;
            padding: 0 14px;
            color: var(--ink);
            border: 1px solid #ded8cf;
            border-radius: 8px;
            background: #fff;
            transition: border-color .18s ease, box-shadow .18s ease;
        }

        .field input::placeholder { color: #9a938b; }
        .field input:focus { border-color: var(--gold); box-shadow: 0 0 0 3px rgba(196, 154, 80, .17); outline: 0; }

        .password-wrap { position: relative; }
        .password-wrap input { padding-right: 52px; }

        .password-toggle {
            position: absolute;
            top: 50%;
            right: 12px;
            display: grid;
            width: 32px;
            height: 32px;
            place-items: center;
            color: #766f68;
            border: 0;
            border-radius: 6px;
            background: transparent;
            cursor: pointer;
            transform: translateY(-50%);
        }

        .password-toggle:hover { color: var(--coffee); background: #f8f5ef; }
        .password-toggle svg { width: 19px; height: 19px; }

        .form-meta {
            display: flex;
            justify-content: flex-end;
            margin: -1px 0 15px;
            font-size: 12px;
        }

        .form-meta a, .portal-link {
            color: #745222;
            font-weight: 700;
            text-decoration: none;
        }

        .form-meta a:hover, .portal-link:hover { color: var(--coffee-dark); text-decoration: underline; }
        .form-meta a[data-forgot-password]:hover,
        .form-meta a[data-forgot-password]:focus,
        .form-meta a[data-forgot-password]:active { text-decoration: none; }
        .forgot-password-notice {
            display: grid;
            gap: 8px;
            margin: -8px 0 14px;
            padding: 12px;
            color: var(--muted);
            border: 1px solid var(--line);
            border-radius: 10px;
            background: #fbf8f2;
            font-size: 12px;
            line-height: 1.45;
            text-align: left;
        }

        .forgot-password-contact {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            min-width: 0;
            padding: 9px 11px;
            color: var(--coffee);
            border: 1px solid var(--line);
            border-radius: 8px;
            background: #fff;
            text-decoration: none;
            transition: border-color .18s ease, background .18s ease, color .18s ease;
        }

        .forgot-password-contact:hover {
            color: var(--coffee-dark);
            border-color: var(--gold);
            background: #fffdf8;
            text-decoration: none;
        }

        .forgot-password-contact-label {
            flex: 0 0 auto;
            color: var(--muted);
            font-size: 10px;
            font-weight: 800;
            letter-spacing: .06em;
            text-transform: uppercase;
        }

        .forgot-password-contact-value {
            min-width: 0;
            overflow-wrap: anywhere;
            font-size: 12px;
            font-weight: 700;
            text-align: right;
        }

        .submit-button {
            width: 100%;
            min-height: 48px;
            color: #fff;
            border: 0;
            border-radius: 9px;
            background: var(--coffee);
            box-shadow: 0 8px 18px rgba(59, 36, 24, .17);
            cursor: pointer;
            font-size: 14px;
            font-weight: 700;
            transition: background .18s ease, transform .18s ease;
        }

        .submit-button:hover { background: var(--coffee-dark); transform: translateY(-1px); }
        .fine-print { margin: 15px 0 0; color: var(--muted); font-size: 11px; line-height: 1.5; text-align: center; }
        .portal-link { display: inline-block; margin-top: 11px; font-size: 12px; }
        [hidden] { display: none !important; }

        /* Sign-in screen polish */
        .photo-panel::before {
            position: absolute;
            z-index: 1;
            inset: 0;
            background: linear-gradient(135deg, rgba(43, 25, 17, .10), rgba(43, 25, 17, .38));
            content: '';
        }

        .form-panel {
            background: var(--paper);
        }

        .login-card {
            position: relative;
            overflow: hidden;
            border-radius: 24px;
        }

        .login-card::before {
            position: absolute;
            top: 0;
            right: 12%;
            left: 12%;
            height: 2px;
            background: linear-gradient(90deg, transparent, rgba(233, 201, 135, .9), transparent);
            content: '';
        }

        .school-logo {
            width: 86px;
            padding: 6px;
            border: 1px solid rgba(196, 154, 80, .30);
            border-radius: 50%;
            background: #fff;
            box-shadow: 0 10px 24px rgba(59, 36, 24, .10);
        }

        .login-tabs {
            border-color: var(--line);
            background: #f4f0e8;
        }

        .login-tab[aria-selected="true"] {
            color: var(--coffee);
            background: rgba(255, 253, 248, .94);
            box-shadow: 0 3px 10px rgba(59, 36, 24, .12);
        }

        .field input {
            min-height: 50px;
            border-color: rgba(120, 94, 58, .20);
            background: #fff;
        }

        .field input:hover {
            border-color: #bdb4a7;
        }

        .submit-button {
            min-height: 52px;
            letter-spacing: .01em;
        }

        .fine-print {
            margin-bottom: 0;
            color: var(--muted);
        }

        .portal-link {
            display: flex;
            min-height: 42px;
            align-items: center;
            justify-content: center;
            margin-top: 14px;
            color: #745222;
            border: 1px solid rgba(255, 255, 255, .55);
            border-radius: 8px;
            background: #fff;
            transition: border-color .18s ease, color .18s ease, background .18s ease, transform .18s ease;
        }

        .portal-link:hover {
            color: var(--coffee-dark);
            border-color: rgba(196, 154, 80, .70);
            background: #fffaf0;
            text-decoration: none;
            transform: translateY(-1px);
        }

        @keyframes rise {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @media (max-width: 860px) {
            .login-page {
                display: block;
                height: 100vh;
                height: 100svh;
                overflow: hidden;
                background: var(--coffee);
            }

            .login-page::before {
                position: fixed;
                z-index: 1;
                inset: 0;
                pointer-events: none;
                background: linear-gradient(180deg, rgba(28, 17, 12, .20) 0%, rgba(28, 17, 12, .34) 45%, rgba(28, 17, 12, .68) 100%);
                content: '';
            }

            .photo-panel { position: absolute; z-index: 2; display: block; inset: 0; min-height: 100%; background: transparent; }
            .photo-panel::before { display: none; }
            .photo-panel::after { background: rgba(28, 17, 12, .18); }
            .form-panel {
                width: 100%;
                height: 100%;
                align-items: center;
                justify-content: center;
                padding: 18px;
                background: rgba(28, 17, 12, .22);
            }
            .login-card {
                width: min(100%, 440px);
                padding: 28px clamp(22px, 6vw, 36px);
                background: rgba(255, 253, 248, .96);
            }
            .school-logo { width: 82px; margin-bottom: 12px; }
            .school-name { margin-bottom: 19px; font-size: 17px; }
        }

        @media (max-width: 420px) {
            .form-panel { padding: 14px; }
            .login-card { padding: 23px 18px; border-radius: 20px; }
            .login-tabs { margin-bottom: 19px; }
            .login-panel h1 { font-size: 19px; }
        }

        @media (max-height: 680px) {
            .login-card { padding-block: 18px; }
            .school-logo { width: 66px; margin-bottom: 8px; }
            .school-name { margin-bottom: 12px; }
            .login-tabs { margin-bottom: 12px; }
            .field { margin-bottom: 9px; }
            .fine-print { margin-top: 10px; }
            .portal-link { min-height: 36px; margin-top: 8px; }
        }

        @media (prefers-reduced-motion: reduce) {
            *, *::before, *::after { animation-duration: .01ms !important; transition-duration: .01ms !important; }
        }
    </style>
</head>
<body>
    <main class="login-page">
        <section class="photo-panel" aria-label="NKUM A.W.M.A 'B' Basic School">
            <img class="photo-panel-image" src="<?= htmlspecialchars($login_background_url, ENT_QUOTES, 'UTF-8') ?>" alt="">
        </section>
        <section class="form-panel" aria-label="School portal sign in">
            <div class="login-card">
                <img class="school-logo" src="assets/images/favicon.png" alt="NKUM A.W.M.A 'B' Basic School crest">
                <p class="school-name">NKUM A.W.M.A 'B' BASIC SCHOOL</p>

                <div class="login-tabs" role="tablist" aria-label="Choose account type">
                    <button class="login-tab" type="button" role="tab" id="staffLoginTab" aria-controls="staffLoginPanel" aria-selected="<?= $selected_parent_tab ? 'false' : 'true' ?>" data-login-tab="staff">Staff</button>
                    <button class="login-tab" type="button" role="tab" id="parentLoginTab" aria-controls="parentLoginPanel" aria-selected="<?= $selected_parent_tab ? 'true' : 'false' ?>" data-login-tab="parent">Parent</button>
                </div>

                <section class="login-panel" id="staffLoginPanel" role="tabpanel" aria-labelledby="staffLoginTab" <?= $selected_parent_tab ? 'hidden' : '' ?>>
                    <h1>Staff sign in</h1>
                    <?php if ($login_error): ?><div class="notice" role="alert"><?= htmlspecialchars((string) $login_error, ENT_QUOTES, 'UTF-8') ?></div><?php endif; ?>
                    <form method="post" action="login.php">
                        <input type="hidden" name="account_type" value="staff">
                        <div class="field">
                            <label for="staffLoginIdentifier">Staff email</label>
                            <input id="staffLoginIdentifier" name="identifier" type="email" autocomplete="username" placeholder="Enter your staff email" required>
                        </div>
                        <div class="field">
                            <label for="staffLoginPassword">Password</label>
                            <div class="password-wrap">
                                <input id="staffLoginPassword" name="password" type="password" autocomplete="current-password" placeholder="Enter your password" required>
                                <button class="password-toggle" type="button" data-password-toggle="staffLoginPassword" aria-label="Show password">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><path d="M2 12s3.5-6 10-6 10 6 10 6-3.5 6-10 6S2 12 2 12Z"/><circle cx="12" cy="12" r="2.5"/></svg>
                                </button>
                            </div>
                        </div>
                        <div class="form-meta">
                            <a href="#forgot-password" data-forgot-password="staffForgotPasswordNotice" aria-controls="staffForgotPasswordNotice" aria-expanded="false">Forgot password?</a>
                        </div>
                        <p class="forgot-password-notice" id="staffForgotPasswordNotice" role="status" hidden>
                            <span>Password recovery is not available yet. Contact the school authorities:</span>
                            <a class="forgot-password-contact" href="tel:<?= htmlspecialchars($school_phone_link, ENT_QUOTES, 'UTF-8') ?>">
                                <span class="forgot-password-contact-label">Phone</span>
                                <span class="forgot-password-contact-value"><?= htmlspecialchars($school_phone, ENT_QUOTES, 'UTF-8') ?></span>
                            </a>
                            <a class="forgot-password-contact" href="mailto:<?= htmlspecialchars($school_email, ENT_QUOTES, 'UTF-8') ?>">
                                <span class="forgot-password-contact-label">Email</span>
                                <span class="forgot-password-contact-value"><?= htmlspecialchars($school_email, ENT_QUOTES, 'UTF-8') ?></span>
                            </a>
                        </p>
                        <button class="submit-button" type="submit">Sign in as Staff</button>
                    </form>
                </section>

                <section class="login-panel" id="parentLoginPanel" role="tabpanel" aria-labelledby="parentLoginTab" <?= $selected_parent_tab ? '' : 'hidden' ?>>
                    <h1>Parent sign in</h1>
                    <?php if ($login_error && $selected_parent_tab): ?><div class="notice" role="alert"><?= htmlspecialchars((string) $login_error, ENT_QUOTES, 'UTF-8') ?></div><?php endif; ?>
                    <form method="post" action="login_parent.php">
                        <?php if ($parent_return_to !== ''): ?><input type="hidden" name="return_to" value="<?= htmlspecialchars($parent_return_to, ENT_QUOTES, 'UTF-8') ?>"><?php endif; ?>
                        <div class="field">
                            <label for="parentLoginIdentifier">Email or contact number</label>
                            <input id="parentLoginIdentifier" name="identifier" type="text" autocomplete="username" placeholder="Enter your email or contact number" required>
                        </div>
                        <div class="field">
                            <label for="parentLoginPassword">Password</label>
                            <div class="password-wrap">
                                <input id="parentLoginPassword" name="password" type="password" autocomplete="current-password" placeholder="First-time password: student ID" required>
                                <button class="password-toggle" type="button" data-password-toggle="parentLoginPassword" aria-label="Show password">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><path d="M2 12s3.5-6 10-6 10 6 10 6-3.5 6-10 6S2 12 2 12Z"/><circle cx="12" cy="12" r="2.5"/></svg>
                                </button>
                            </div>
                        </div>
                        <div class="form-meta">
                            <a href="#forgot-password" data-forgot-password="parentForgotPasswordNotice" aria-controls="parentForgotPasswordNotice" aria-expanded="false">Forgot password?</a>
                        </div>
                        <p class="forgot-password-notice" id="parentForgotPasswordNotice" role="status" hidden>
                            <span>Password recovery is not available yet. Contact the school authorities:</span>
                            <a class="forgot-password-contact" href="tel:<?= htmlspecialchars($school_phone_link, ENT_QUOTES, 'UTF-8') ?>">
                                <span class="forgot-password-contact-label">Phone</span>
                                <span class="forgot-password-contact-value"><?= htmlspecialchars($school_phone, ENT_QUOTES, 'UTF-8') ?></span>
                            </a>
                            <a class="forgot-password-contact" href="mailto:<?= htmlspecialchars($school_email, ENT_QUOTES, 'UTF-8') ?>">
                                <span class="forgot-password-contact-label">Email</span>
                                <span class="forgot-password-contact-value"><?= htmlspecialchars($school_email, ENT_QUOTES, 'UTF-8') ?></span>
                            </a>
                        </p>
                        <button class="submit-button" type="submit">Sign in as Parent</button>
                    </form>
                </section>

                <p class="fine-print">Agona Nkum, Ghana</p>
                <a class="portal-link" href="index.php?view=portal">Explore the school portal</a>
            </div>
        </section>
    </main>
    <script>
        window.addEventListener('pageshow', function (event) {
            if (event.persisted) window.location.reload();
        });

        document.querySelectorAll('[data-login-tab]').forEach(function (tab) {
            tab.addEventListener('click', function () {
                var role = tab.dataset.loginTab;
                document.querySelectorAll('[data-login-tab]').forEach(function (item) {
                    item.setAttribute('aria-selected', item === tab ? 'true' : 'false');
                });
                document.getElementById('staffLoginPanel').hidden = role !== 'staff';
                document.getElementById('parentLoginPanel').hidden = role !== 'parent';
            });
        });
        document.querySelectorAll('[data-password-toggle]').forEach(function (button) {
            button.addEventListener('click', function () {
                var input = document.getElementById(button.dataset.passwordToggle);
                var show = input.type === 'password';
                input.type = show ? 'text' : 'password';
                button.setAttribute('aria-label', show ? 'Hide password' : 'Show password');
            });
        });
        document.querySelectorAll('[data-forgot-password]').forEach(function (link) {
            link.addEventListener('click', function (event) {
                event.preventDefault();
                var notice = document.getElementById(link.dataset.forgotPassword);
                var expanded = link.getAttribute('aria-expanded') === 'true';
                notice.hidden = expanded;
                link.setAttribute('aria-expanded', expanded ? 'false' : 'true');
            });
        });
    </script>
</body>
</html>
<?php
    exit;
endif;

if ($show_school_portal) {
    require __DIR__ . '/includes/school_profile_portal.php';
    exit;
}

$pageTitle = $school_name . ' — Official Store & Staff Portal';

require_once __DIR__ . '/includes/header.php';
?>

<!-- ==================== NAVBAR ==================== -->
<nav class="navbar navbar-expand-lg navbar-gss" id="mainNavbar">
    <div class="container">
        <a class="navbar-brand" href="#top"><?= htmlspecialchars($school_name) ?></a>
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="modal" data-bs-target="#mobileMenu" aria-label="Open menu">
            <i class="bi bi-list fs-2 text-primary-gss"></i>
        </button>
        <div class="collapse navbar-collapse d-none d-lg-flex">
            <ul class="navbar-nav ms-auto align-items-lg-center">
                <li class="nav-item"><a class="nav-link" href="index.php?view=login">Portal Login</a></li>
                <li class="nav-item"><a class="nav-link" href="#" id="openPublicAdmission">Admission</a></li>
                <li class="nav-item"><a class="nav-link" href="media.php">Media</a></li>
                <li class="nav-item"><a class="nav-link" href="#feePayment" data-bs-toggle="modal">Payments</a></li>
                <li class="nav-item ms-lg-2">
                    <button type="button" class="btn btn-gss-outline btn-ripple" data-bs-toggle="modal" data-bs-target="#parentLoginModal">
                        <i class="bi bi-person me-1"></i> Parent Login
                    </button>
                </li>
                <li class="nav-item ms-lg-2">
                    <button type="button" class="btn btn-gss-primary btn-ripple" data-bs-toggle="modal" data-bs-target="#staffLoginModal">
                        <i class="bi bi-shield-lock me-1"></i> Staff Login
                    </button>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- Mobile modal menu -->
<div class="modal fade" tabindex="-1" id="mobileMenu" aria-labelledby="mobileMenuLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-sm">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="mobileMenuLabel">Menu</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close menu"></button>
            </div>
            <div class="modal-body d-flex flex-column">
        <a class="nav-link fs-5 mb-2" href="index.php?view=login">Portal Login</a>
        <a class="nav-link fs-5 mb-2" href="#" id="openPublicAdmissionMobile" data-bs-dismiss="modal">Admission</a>
        <a class="nav-link fs-5 mb-2" href="media.php">Media</a>
        <a class="nav-link fs-5 mb-2" href="#feePayment" data-bs-toggle="modal" data-bs-dismiss="modal">Payments</a>
        <button type="button" class="btn btn-gss-primary btn-ripple mt-auto" data-bs-toggle="modal" data-bs-target="#parentLoginModal" data-bs-dismiss="modal">
            <i class="bi bi-person me-1"></i> Parent Login
        </button>
        <button type="button" class="btn btn-gss-outline btn-ripple mt-2" data-bs-toggle="modal" data-bs-target="#staffLoginModal" data-bs-dismiss="modal">
            <i class="bi bi-shield-lock me-1"></i> Staff Login
        </button>
            </div>
        </div>
    </div>
</div>

<!-- ==================== HERO ==================== -->
<header class="hero-gss" id="top">
    <span class="hero-shape s1"></span>
    <span class="hero-shape s2"></span>
    <span class="hero-shape s3"></span>
    <div class="container position-relative">
        <div class="row align-items-center g-5">
            <div class="col-lg-6 fade-left" data-animate>
                <span class="eyebrow"><i class="bi bi-mortarboard-fill me-1"></i> Official School Store & Portal</span>
                <h1 class="my-3"><?= htmlspecialchars($school_motto) ?></h1>
                <p class="lead"><strong>Our Vision:</strong> To raise morally upright and innovative learners, prepared to face future challenges with integrity and skill.</p>
                <div class="hero-actions d-flex flex-wrap gap-3 mt-4">
                    <a href="#feePayment" data-bs-toggle="modal" class="btn btn-gss-outline btn-lg" style="border-color:rgba(255,255,255,.5); color:#fff;"><i class="bi bi-credit-card me-1"></i> Pay School Fees</a>
                </div>
            </div>
            <div class="col-lg-6 text-center zoom-in" data-animate>
                <div class="position-relative d-inline-block">
                    <img src="<?= htmlspecialchars($school_logo) ?>" alt="<?= htmlspecialchars($school_name) ?> Logo" class="hero-float-img" style="max-width:320px;">
                </div>
            </div>
        </div>
    </div>
</header>

<!-- ==================== STATS ==================== -->
<section class="py-5" id="about">
    <div class="container">
        <div class="row g-4 text-center">
            <div class="col-6 col-md-3 fade-up" data-animate>
                <div class="stat-box"><div class="num"><?= number_format($student_count) ?></div><div class="label">Students</div></div>
            </div>
            <div class="col-6 col-md-3 fade-up" data-animate>
                <div class="stat-box"><div class="num"><?= number_format($teacher_count) ?></div><div class="label">Teaching Staff</div></div>
            </div>
            <div class="col-6 col-md-3 fade-up" data-animate>
                <div class="stat-box"><div class="num">98%</div><div class="label">BECE Pass Rate</div></div>
            </div>
            <div class="col-6 col-md-3 fade-up" data-animate>
                <div class="stat-box"><div class="num"><?= number_format($years_of_excellence) ?></div><div class="label">Years of Excellence</div></div>
            </div>
        </div>
        <div class="row mt-5 g-4">
            <div class="col-md-6 fade-right" data-animate>
                <div class="d-flex justify-content-between mb-1"><span class="fw-semibold">Academic Excellence</span><span class="text-muted small">96%</span></div>
                <div class="progress-gss"><div class="progress-bar" style="width:96%"></div></div>
            </div>
            <div class="col-md-6 fade-left" data-animate>
                <div class="d-flex justify-content-between mb-1"><span class="fw-semibold">Parent Satisfaction</span><span class="text-muted small">94%</span></div>
                <div class="progress-gss"><div class="progress-bar" style="width:94%"></div></div>
            </div>
        </div>
    </div>
</section>

<!-- ==================== FLASH / ORDER CONFIRMATION ==================== -->
<?php if ($flash && !$order_confirmation): ?>
<div class="container">
    <div class="alert alert-warning alert-dismissible fade show rounded-4" role="alert">
        <?= htmlspecialchars($flash) ?>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</div>
<?php endif; ?>

<!-- ==================== SCHOOL FEE PAYMENT ==================== -->
<div class="modal fade" id="feePayment" tabindex="-1" aria-labelledby="feePaymentLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content">
            <div class="modal-header">
                <div>
                    <span class="eyebrow"><i class="bi bi-credit-card"></i> Secure Payments</span>
                    <h2 class="modal-title h4 mb-0" id="feePaymentLabel">Pay School Fees</h2>
                </div>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p class="text-muted">Enter the student's name and class to view the fees assigned to that class.</p>
                <form id="feePaymentForm" novalidate>
                    <div class="row g-3">
                        <div class="col-md-7">
                            <label class="form-label fw-semibold" for="feeStudentName">Student full name</label>
                            <input type="text" class="form-control" id="feeStudentName" placeholder="Enter student's full name" required>
                        </div>
                        <div class="col-md-5">
                            <label class="form-label fw-semibold" for="feeStudentClass">Class</label>
                            <select class="form-select" id="feeStudentClass" required>
                                <option value="">Select class</option>
                                <?php foreach ($shop_classes as $class): ?>
                                    <option value="<?= (int) $class['id'] ?>"><?= htmlspecialchars($class['class_name']) ?></option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                    </div>
                    <button type="button" class="btn btn-gss-primary mt-3" id="findFeeStudent"><i class="bi bi-search me-1"></i> Find Student</button>
                    <div id="feeStudentMessage" class="small mt-3" role="status"></div>
                    <div id="feeStudentDetails" class="mt-3 p-3 rounded-3 bg-light" hidden></div>
                    <div id="feeList" class="mt-3" hidden>
                        <h5 class="mb-3">Fees for this class</h5>
                        <div id="feeOptions" class="d-grid gap-2"></div>
                        <div id="feePaymentTotal" class="d-flex justify-content-between align-items-center mt-3 p-3 rounded-3 bg-light fw-bold" aria-live="polite">
                            <span>Total to pay</span><span>GH₵ 0.00</span>
                        </div>
                        <button type="submit" class="btn btn-gss-gold mt-3" id="paySelectedFee" disabled><i class="bi bi-shield-check me-1"></i> Pay Selected Fees with Paystack</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- ==================== SHOP ==================== -->
<section id="shop" hidden>
    <div class="container">
        <div class="section-heading fade-up" data-animate>
            <span class="eyebrow"><i class="bi bi-shop"></i> Official Store</span>
            <h2>Browse the Store</h2>
            <div class="underline"></div>
            <p>Guest checkout available — no account needed. Pay securely with Paystack.</p>
        </div>

        <div class="shop-toolbar">
            <div class="shop-search">
                <i class="bi bi-search"></i>
                <input type="text" class="form-control" id="shopSearchInput" placeholder="Search products…">
            </div>
            <div class="category-pills">
                <button type="button" class="btn active" data-category="all">All Items</button>
                <?php foreach ($categories as $cat): ?>
                    <button type="button" class="btn" data-category="<?= htmlspecialchars($cat) ?>"><?= htmlspecialchars($cat) ?></button>
                <?php endforeach; ?>
            </div>
        </div>

        <div class="row g-4" id="productGrid">
            <?php if (empty($products)): ?>
                <div class="col-12 text-center text-muted py-5">No products are available right now. Please check back later.</div>
            <?php else: ?>
                <?php foreach ($products as $product):
                    $inStock = (int)$product['stock'] > 0;
                ?>
                <div class="col-6 col-md-4 col-lg-3 product-col">
                    <div class="card product-card-gss" data-product-card data-name="<?= htmlspecialchars($product['name']) ?>" data-category="<?= htmlspecialchars($product['category'] ?? '') ?>">
                        <div class="img-wrap">
                            <img src="<?= htmlspecialchars($product['image_url'] ?: 'assets/images/logo.png') ?>" alt="<?= htmlspecialchars($product['name']) ?>" loading="lazy">
                            <span class="badge price-badge">
                                <?php if ($product['old_price'] !== null): ?><del>GH₵ <?= number_format($product['old_price'], 2) ?></del> <?php endif; ?>GH₵ <?= number_format($product['price'], 2) ?>
                            </span>
                            <span class="badge stock-badge <?= $inStock ? 'text-bg-success' : 'text-bg-danger' ?>"><?= (int) $product['stock'] ?> in stock</span>
                        </div>
                        <div class="card-body">
                            <div class="category-tag"><?= htmlspecialchars($product['category'] ?? 'General') ?></div>
                            <h3 class="product-title"><?= htmlspecialchars($product['name']) ?></h3>
                            <?php if (!empty($product['description'])): ?><p class="small text-muted"><?= htmlspecialchars($product['description']) ?></p><?php endif; ?>
                            <div class="rating" data-bs-toggle="tooltip" title="4.8 out of 5">
                                <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-half"></i>
                                <span class="small text-muted ms-1">(4.8)</span>
                            </div>
                            <div class="card-actions">
                                <?php if ($inStock): ?>
                                    <form method="post" action="index.php#shop" class="flex-fill cart-action-form">
                                        <input type="hidden" name="action" value="add_to_cart">
                                        <input type="hidden" name="product_id" value="<?= (int)$product['id'] ?>">
                                        <input type="hidden" name="ajax" value="1">
                                        <button type="submit" class="btn btn-gss-outline btn-ripple w-100 add-to-cart-btn"><i class="bi bi-cart-plus"></i></button>
                                    </form>
                                    <button type="button" class="btn btn-gss-gold btn-ripple flex-fill buy-now-btn" data-product-id="<?= (int)$product['id'] ?>">Buy Now</button>
                                <?php else: ?>
                                    <button type="button" class="btn btn-gss-outline w-100" disabled>Unavailable</button>
                                <?php endif; ?>
                            </div>
                        </div>
                    </div>
                </div>
                <?php endforeach; ?>
            <?php endif; ?>
            <div id="shopEmptyState" class="col-12 text-center text-muted py-5" style="display:none;">No products match your search.</div>
        </div>

        <nav class="mt-5 d-flex justify-content-center" aria-label="Product pagination">
            <ul class="pagination pagination-gss">
                <li class="page-item"><a class="page-link" href="#shop"><i class="bi bi-chevron-left"></i></a></li>
                <li class="page-item active"><a class="page-link" href="#shop">1</a></li>
                <li class="page-item"><a class="page-link" href="#shop">2</a></li>
                <li class="page-item"><a class="page-link" href="#shop">3</a></li>
                <li class="page-item"><a class="page-link" href="#shop"><i class="bi bi-chevron-right"></i></a></li>
            </ul>
        </nav>
    </div>
</section>

<!-- ==================== TESTIMONIALS ==================== -->
<section class="bg-white">
    <div class="container">
        <div class="section-heading fade-up" data-animate>
            <span class="eyebrow"><i class="bi bi-chat-quote"></i> Testimonials</span>
            <h2>What Parents Say</h2>
            <div class="underline"></div>
        </div>
        <div id="testimonialCarousel" class="carousel slide" data-bs-ride="carousel">
            <div class="carousel-inner">
                <div class="carousel-item active">
                    <div class="testimonial-card">
                        <i class="fa-solid fa-quote-left quote-icon"></i>
                        <p class="fs-5 my-3">"Ordering my daughter's uniforms took five minutes, and the staff portal keeps everything organized for the teachers too."</p>
                        <div class="fw-accent">Mrs. Adjoa Mensah</div>
                        <div class="small text-muted">Parent, Basic 4</div>
                    </div>
                </div>
                <div class="carousel-item">
                    <div class="testimonial-card">
                        <i class="fa-solid fa-quote-left quote-icon"></i>
                        <p class="fs-5 my-3">"Paying school fees online has saved me so much time — no more standing in line at the office."</p>
                        <div class="fw-accent">Mr. Kwame Owusu</div>
                        <div class="small text-muted">Parent, Basic 7</div>
                    </div>
                </div>
                <div class="carousel-item">
                    <div class="testimonial-card">
                        <i class="fa-solid fa-quote-left quote-icon"></i>
                        <p class="fs-5 my-3">"The teacher dashboard makes it easy to keep track of my class at a glance."</p>
                        <div class="fw-accent">Ms. Efua Boateng</div>
                        <div class="small text-muted">Class Teacher</div>
                    </div>
                </div>
            </div>
            <div class="carousel-indicators gss position-relative mt-4">
                <button type="button" data-bs-target="#testimonialCarousel" data-bs-slide-to="0" class="active"></button>
                <button type="button" data-bs-target="#testimonialCarousel" data-bs-slide-to="1"></button>
                <button type="button" data-bs-target="#testimonialCarousel" data-bs-slide-to="2"></button>
            </div>
        </div>
    </div>
</section>

<!-- ==================== FAQ ==================== -->
<section id="faq">
    <div class="container">
        <div class="section-heading fade-up" data-animate>
            <span class="eyebrow"><i class="bi bi-question-circle"></i> Help</span>
            <h2>Frequently Asked Questions</h2>
            <div class="underline"></div>
        </div>
        <div class="accordion accordion-gss mx-auto" style="max-width:760px;" id="faqAccordion">
            <div class="accordion-item">
                <h2 class="accordion-header">
                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#faq1">Do I need an account to shop?</button>
                </h2>
                <div id="faq1" class="accordion-collapse collapse show" data-bs-parent="#faqAccordion">
                    <div class="accordion-body">No — guest checkout is available for everyone. Just add items to your cart and check out with your name, phone number and delivery address.</div>
                </div>
            </div>
            <div class="accordion-item">
                <h2 class="accordion-header">
                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq2">How do I pay school fees online?</button>
                </h2>
                <div id="faq2" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                    <div class="accordion-body">Use the Payments section on this page, select your ward's class fee, and complete the secure Paystack checkout.</div>
                </div>
            </div>
            <div class="accordion-item">
                <h2 class="accordion-header">
                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq3">Who can use the school sign-in?</button>
                </h2>
                <div id="faq3" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                    <div class="accordion-body">The same sign-in is used by the Headmaster, staff, and parents. Use the identifier and password assigned or created for your account.</div>
                </div>
            </div>
        </div>
    </div>
</section>

<div class="public-admission-overlay" id="publicAdmissionOverlay" hidden>
    <div class="public-admission-panel">
        <button type="button" class="public-admission-close" id="closePublicAdmission" aria-label="Close admission form"><i class="bi bi-x-lg"></i></button>
        <div id="publicAdmissionContent"><div class="public-admission-loading">Loading admission form...</div></div>
    </div>
</div>
<style>
.public-admission-overlay{position:fixed;inset:0;z-index:1080;display:grid;place-items:center;padding:1rem;background:rgba(7,31,77,.64);overflow-y:auto}.public-admission-overlay[hidden]{display:none}.public-admission-panel{position:relative;width:min(100%,1100px);max-height:calc(100vh - 2rem);overflow-y:auto;background:#fff;border-radius:12px;box-shadow:0 24px 70px rgba(0,0,0,.3)}.public-admission-close{position:sticky;float:right;top:.8rem;right:.8rem;z-index:5;width:40px;height:40px;margin:-.2rem .8rem 0 0;border:0;border-radius:50%;background:#fff;color:#173b76;box-shadow:0 2px 10px rgba(0,0,0,.2);cursor:pointer}.public-admission-loading{padding:4rem;text-align:center;color:#64748b}@media(max-width:700px){.public-admission-overlay{padding:0}.public-admission-panel{max-height:100vh;border-radius:0}}
</style>
<script>
(function () {
    const overlay = document.getElementById('publicAdmissionOverlay');
    const content = document.getElementById('publicAdmissionContent');
    const closeButton = document.getElementById('closePublicAdmission');
    function closeAdmission() { overlay.hidden = true; content.innerHTML = '<div class="public-admission-loading">Loading admission form...</div>'; }
    function openAdmission(event) {
        event.preventDefault(); overlay.hidden = false;
        fetch('staff/superadmin/students/add_student.php?public=1&modal=1')
            .then(function (response) { if (!response.ok) throw new Error(); return response.text(); })
            .then(function (html) { content.innerHTML = html; content.querySelectorAll('script').forEach(function (oldScript) { const newScript = document.createElement('script'); Array.from(oldScript.attributes).forEach(function (attribute) { newScript.setAttribute(attribute.name, attribute.value); }); newScript.textContent = oldScript.textContent; oldScript.replaceWith(newScript); }); })
            .catch(function () { content.innerHTML = '<div class="public-admission-loading">Unable to load the admission form. Please try again.</div>'; });
    }
    document.getElementById('openPublicAdmission')?.addEventListener('click', openAdmission);
    document.getElementById('openPublicAdmissionMobile')?.addEventListener('click', openAdmission);
    closeButton.addEventListener('click', closeAdmission);
    overlay.addEventListener('click', function (event) { if (event.target === overlay) closeAdmission(); });
    document.addEventListener('keydown', function (event) { if (event.key === 'Escape' && !overlay.hidden) closeAdmission(); });
})();
</script>

<script>
(function () {
    const form = document.getElementById('feePaymentForm');
    if (!form) return;

    const nameInput = document.getElementById('feeStudentName');
    const classInput = document.getElementById('feeStudentClass');
    const findButton = document.getElementById('findFeeStudent');
    const message = document.getElementById('feeStudentMessage');
    const details = document.getElementById('feeStudentDetails');
    const feeList = document.getElementById('feeList');
    const options = document.getElementById('feeOptions');
    const paymentTotal = document.getElementById('feePaymentTotal');
    const payButton = document.getElementById('paySelectedFee');
    let student = null;

    function escapeHtml(value) {
        return String(value ?? '').replace(/[&<>'"]/g, function (character) {
            return {'&': '&amp;', '<': '&lt;', '>': '&gt;', "'": '&#39;', '"': '&quot;'}[character];
        });
    }

    function showMessage(text, type) {
        message.textContent = text;
        message.className = 'small mt-3 text-' + (type || 'muted');
    }

    function resetResults() {
        student = null;
        details.hidden = true;
        feeList.hidden = true;
        options.innerHTML = '';
        paymentTotal.querySelector('span:last-child').textContent = 'GH₵ 0.00';
        payButton.disabled = true;
    }

    function updatePaymentTotal() {
        const selected = Array.from(options.querySelectorAll('.fee-choice:checked'));
        const total = selected.reduce(function (sum, fee) { return sum + Number(fee.dataset.amount); }, 0);
        paymentTotal.querySelector('span:last-child').textContent = 'GH₵ ' + total.toFixed(2);
        payButton.disabled = selected.length === 0;
    }

    findButton.addEventListener('click', function () {
        resetResults();
        if (!nameInput.value.trim() || !classInput.value) {
            showMessage('Enter the student name and select a class.', 'danger');
            return;
        }
        findButton.disabled = true;
        showMessage('Finding student...', 'muted');
        const data = new FormData();
        data.append('action', 'lookup_fee_student');
        data.append('student_name', nameInput.value.trim());
        data.append('class_id', classInput.value);
        fetch('index.php', { method: 'POST', body: data })
            .then(function (response) { return response.json(); })
            .then(function (result) {
                if (!result.success) throw new Error(result.message);
                student = result.student;
                details.hidden = false;
                details.innerHTML = '<strong>' + escapeHtml([student.first_name, student.middle_name, student.last_name].filter(Boolean).join(' ')) + '</strong>'
                    + '<br>Student ID: ' + escapeHtml(student.admission_number)
                    + '<br>Father: ' + escapeHtml(student.father_name || 'Not provided') + ' · ' + escapeHtml(student.father_contact || 'No contact')
                    + '<br>Mother: ' + escapeHtml(student.mother_name || 'Not provided') + ' · ' + escapeHtml(student.mother_contact || 'No contact')
                    + '<br>Location: ' + escapeHtml(student.location || 'Not provided');
                if (!result.fees.length) {
                    showMessage('No active fees are configured for this class.', 'warning');
                    return;
                }
                feeList.hidden = false;
                options.innerHTML = result.fees.map(function (fee) {
                    const paid = Number(fee.paid) === 1;
                    return '<label class="d-flex justify-content-between align-items-center gap-3 p-3 border rounded-3 ' + (paid ? 'bg-light text-success' : '') + '">'
                        + '<span><input class="form-check-input me-2 fee-choice" type="checkbox" name="fee_type_ids[]" value="' + Number(fee.id) + '" data-amount="' + Number(fee.amount) + '" ' + (paid ? 'disabled' : '') + '>'
                        + '<strong>' + escapeHtml(fee.name) + '</strong></span><span>GH₵ ' + Number(fee.amount).toFixed(2) + (paid ? ' <i class="bi bi-check-circle-fill"></i> Done' : '') + '</span></label>';
                }).join('');
                options.querySelectorAll('.fee-choice').forEach(function (choice) {
                    choice.addEventListener('change', function () {
                        updatePaymentTotal();
                    });
                });
                updatePaymentTotal();
                showMessage('Select one or more unpaid fees to continue.', 'success');
            })
            .catch(function (error) { showMessage(error.message, 'danger'); })
            .finally(function () { findButton.disabled = false; });
    });

    form.addEventListener('submit', function (event) {
        event.preventDefault();
        const selected = Array.from(options.querySelectorAll('.fee-choice:checked'));
        if (!student || !selected.length) return;
        if (!window.PaystackPop) { showMessage('Paystack is unavailable. Please try again.', 'danger'); return; }
        const config = <?= json_encode(file_exists(__DIR__ . '/db/paystack.php') ? require __DIR__ . '/db/paystack.php' : []) ?>;
        const email = student.father_email || student.mother_email;
        if (!config.public_key || !email) { showMessage('A valid parent email is required for Paystack payment.', 'danger'); return; }
        payButton.disabled = true;
        const handler = PaystackPop.setup({
            key: config.public_key,
            email: email,
            amount: Math.round(selected.reduce(function (total, fee) { return total + Number(fee.dataset.amount); }, 0) * 100),
            currency: config.currency || 'GHS',
            ref: 'fee_' + Date.now() + '_' + Math.floor(Math.random() * 100000),
            callback: function (response) {
                const data = new FormData();
                data.append('action', 'verify_fee_payment');
                data.append('reference', response.reference);
                data.append('student_id', student.id);
                data.append('class_id', student.class_id);
                data.append('fee_type_ids', JSON.stringify(selected.map(function (fee) { return Number(fee.value); })));
                fetch('index.php', { method: 'POST', body: data })
                    .then(function (result) { return result.json(); })
                    .then(function (result) {
                        if (!result.success) throw new Error(result.message);
                        selected.forEach(function (fee) {
                            fee.disabled = true;
                            fee.closest('label').classList.add('bg-light', 'text-success');
                            fee.closest('label').querySelector('span:last-child').innerHTML += ' <i class="bi bi-check-circle-fill"></i> Done';
                        });
                        payButton.disabled = true;
                        showMessage(result.message, 'success');
                    })
                    .catch(function (error) { payButton.disabled = false; showMessage(error.message, 'danger'); });
            },
            onClose: function () { payButton.disabled = false; }
        });
        handler.openIframe();
    });
})();
</script>

<?php
require_once __DIR__ . '/includes/footer.php';
?>
