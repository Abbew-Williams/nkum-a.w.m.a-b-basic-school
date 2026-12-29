<?php
declare(strict_types=1);

session_start();
require_once __DIR__ . '/../../vendor/autoload.php';
require_once __DIR__ . '/../../db/db_connect.php';
require_once __DIR__ . '/../../includes/parent_portal.php';
require_once __DIR__ . '/../../staff/includes/auth_functions.php';

$student_id = filter_input(INPUT_GET, 'student_id', FILTER_VALIDATE_INT) ?: 0;
$return_to = 'parent/children/child.php?student_id=' . $student_id;
$is_staff = is_logged_in() && is_authorized(['super_admin', 'admin']);
if (empty($_SESSION['parent_id']) && !$is_staff) {
    header('Location: ' . gss_url('index.php?view=login&role=parent&return_to=' . rawurlencode($return_to) . '#parentLoginModal'));
    exit;
}

$parent = null;
$accessible_student_ids = [];
if (!$is_staff) {
    $parent_stmt = $pdo->prepare('SELECT email, contact, student_id, role, must_change_password FROM parents WHERE id = ? LIMIT 1');
    $parent_stmt->execute([(int) $_SESSION['parent_id']]);
    $parent = $parent_stmt->fetch(PDO::FETCH_ASSOC);
    $accessible_student_ids = $parent ? parent_portal_accessible_student_ids($pdo, $parent) : [];
}
if ($student_id <= 0 || (!$is_staff && (!$parent || !in_array($student_id, $accessible_student_ids, true)))) {
    http_response_code(404);
    exit('Student ID card is unavailable.');
}

$student_stmt = $pdo->prepare("SELECT s.id, s.first_name, s.middle_name, s.last_name, s.admission_number,
        s.admission_date, s.created_at, s.profile_image
    FROM students s
    WHERE s.id = ? AND s.status = 'active'
    LIMIT 1");
$student_stmt->execute([$student_id]);
$student = $student_stmt->fetch(PDO::FETCH_ASSOC);
if (!$student) {
    http_response_code(404);
    exit('Student ID card is unavailable.');
}

$headmaster_stmt = $pdo->query("SELECT full_name, email, contact FROM users
    WHERE role IN ('headmaster', 'super_admin') AND status = 'active'
    ORDER BY CASE WHEN role = 'headmaster' THEN 0 ELSE 1 END, full_name
    LIMIT 1");
$headmaster = $headmaster_stmt->fetch(PDO::FETCH_ASSOC) ?: [];

$escape = static fn ($value): string => htmlspecialchars((string) $value, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
$student_name = trim(implode(' ', array_filter([
    $student['first_name'] ?? '',
    $student['middle_name'] ?? '',
    $student['last_name'] ?? '',
])));
$admission_date_value = trim((string) ($student['admission_date'] ?? ''));
if ($admission_date_value === '') $admission_date_value = trim((string) ($student['created_at'] ?? ''));
$admission_timestamp = $admission_date_value !== '' ? strtotime($admission_date_value) : false;
$admission_date = $admission_timestamp !== false ? date('jS F, Y', $admission_timestamp) : 'Not provided';
$app_root = realpath(dirname(__DIR__, 2));
if ($app_root === false) {
    http_response_code(500);
    exit('Student ID card generation is unavailable.');
}

$public_app_url = trim((string) (getenv('GSS_APP_URL') ?: ''));
$request_host = strtolower(trim((string) ($_SERVER['HTTP_HOST'] ?? '')));
$request_host_name = strtolower((string) (parse_url('https://' . $request_host, PHP_URL_HOST) ?: ''));
$request_is_https = isset($_SERVER['HTTPS']) && strtolower((string) $_SERVER['HTTPS']) !== 'off';
$request_scheme = $request_is_https ? 'https' : 'http';
$request_ip = filter_var($request_host_name, FILTER_VALIDATE_IP, FILTER_FLAG_IPV4);
$server_ip = filter_var((string) ($_SERVER['SERVER_ADDR'] ?? ''), FILTER_VALIDATE_IP, FILTER_FLAG_IPV4);
$is_private_request_ip = $request_ip !== false
    && filter_var($request_ip, FILTER_VALIDATE_IP, FILTER_FLAG_NO_PRIV_RANGE | FILTER_FLAG_NO_RES_RANGE) === false;
$is_lan_request = $is_private_request_ip && $request_ip === $server_ip;
$is_loopback_request = in_array($request_host_name, ['localhost', '127.0.0.1'], true);
$is_local_request = $is_loopback_request || $is_lan_request;
$is_cloudflare_tunnel_request = str_ends_with($request_host_name, '.trycloudflare.com');
$auto_local_app_url = false;
if ($public_app_url === '' && $is_cloudflare_tunnel_request) {
    $public_app_url = 'https://' . $request_host_name . GSS_APP_BASE_PATH;
} elseif ($public_app_url === '' && $is_local_request) {
    $local_host = $request_host_name;
    if ($is_loopback_request) {
        $local_host = '';
        $socket = @stream_socket_client('udp://8.8.8.8:80', $socket_errno, $socket_error, 1);
        if (is_resource($socket)) {
            $socket_name = stream_socket_get_name($socket, true);
            if (is_string($socket_name)) {
                $candidate_host = (string) strstr($socket_name, ':', true);
                if (filter_var($candidate_host, FILTER_VALIDATE_IP, FILTER_FLAG_IPV4)) {
                    $local_host = $candidate_host;
                }
            }
            fclose($socket);
        }
        if ($local_host === '') {
            $hostname_ip = gethostbyname(gethostname());
            if ($hostname_ip !== '127.0.0.1' && filter_var($hostname_ip, FILTER_VALIDATE_IP, FILTER_FLAG_IPV4)) {
                $local_host = $hostname_ip;
            }
        }
    }
    if ($local_host !== '' && !in_array($local_host, ['127.0.0.1', '::1'], true)) {
        $public_app_url = $request_scheme . '://' . $local_host . GSS_APP_BASE_PATH;
        $auto_local_app_url = true;
    } else {
        $public_app_url = $request_scheme . '://' . $request_host . GSS_APP_BASE_PATH;
        $auto_local_app_url = true;
    }
} elseif ($public_app_url === '') {
    $website_stmt = $pdo->prepare("SELECT setting_value FROM settings WHERE setting_key = 'school_website' LIMIT 1");
    $website_stmt->execute();
    $public_app_url = trim((string) ($website_stmt->fetchColumn() ?: ''));
}
$public_url_parts = parse_url($public_app_url);
$public_host = strtolower((string) ($public_url_parts['host'] ?? ''));
$public_scheme = strtolower((string) ($public_url_parts['scheme'] ?? ''));
$public_ip = filter_var($public_host, FILTER_VALIDATE_IP);
$is_local_test_url = $auto_local_app_url
    || (($is_local_request)
        && $public_host === $request_host_name
        && in_array($public_scheme, ['http', 'https'], true));
if ($public_url_parts === false
    || ($public_scheme !== 'https' && !$is_local_test_url)
    || $public_host === ''
    || isset($public_url_parts['user'])
    || isset($public_url_parts['pass'])
    || isset($public_url_parts['query'])
    || isset($public_url_parts['fragment'])
    || (!$is_local_test_url && (
        in_array($public_host, ['localhost', '127.0.0.1', '::1'], true)
        || str_ends_with($public_host, '.localhost')
        || str_ends_with($public_host, '.local')
        || ($public_ip !== false && filter_var($public_ip, FILTER_VALIDATE_IP, FILTER_FLAG_NO_PRIV_RANGE | FILTER_FLAG_NO_RES_RANGE) === false)
    ))) {
    http_response_code(500);
    exit('Configure a public HTTPS school website before generating a parent-facing ID card. HTTPS localhost is allowed for local testing only.');
}
if (!$is_local_test_url && $public_ip === false) {
    $resolved_records = @dns_get_record($public_host, DNS_A | DNS_AAAA);
    if (!is_array($resolved_records) || !$resolved_records) {
        error_log('Student ID card QR host does not resolve publicly: ' . $public_host);
        http_response_code(500);
        exit('The configured school website does not resolve publicly yet. Please update the public website address before downloading a scannable ID card.');
    }
}
$public_path = trim((string) ($public_url_parts['path'] ?? ''), '/');
if (preg_match('~(?:^|/)index\.php$~i', $public_path)) {
    $public_path = trim((string) dirname($public_path), '.\\/');
}
if ($public_path !== '' && preg_match('~(?:^|/)\.{1,2}(?:/|$)|%2e~i', $public_path)) {
    http_response_code(500);
    exit('The configured school website path is invalid for the ID card QR code.');
}
$public_origin = $public_scheme . '://' . $public_host;
if (isset($public_url_parts['port'])) $public_origin .= ':' . (int) $public_url_parts['port'];
$public_app_path = $public_path !== '' ? '/' . $public_path : '';
$scan_url = $public_origin . $public_app_path . '/parent/children/card-view.php?student_id=' . $student_id;

$image_data_uri = static function (string $relative_path) use ($app_root): string {
    $relative_path = trim($relative_path);
    if ($relative_path === '') return '';
    $relative_path = str_replace(['/', '\\'], DIRECTORY_SEPARATOR, ltrim($relative_path, '/\\'));
    $root = realpath($app_root);
    $path = realpath($app_root . DIRECTORY_SEPARATOR . $relative_path);
    if ($root === false || $path === false || !is_file($path) || !is_readable($path)) return '';
    $root_prefix = rtrim($root, DIRECTORY_SEPARATOR) . DIRECTORY_SEPARATOR;
    if (strncasecmp($path, $root_prefix, strlen($root_prefix)) !== 0) return '';
    $image_info = getimagesize($path);
    if (!$image_info || !in_array($image_info['mime'] ?? '', ['image/jpeg', 'image/png', 'image/webp'], true)) return '';
    $contents = file_get_contents($path);
    if ($contents === false) return '';
    $source = @imagecreatefromstring($contents);
    if ($source === false) return '';

    $source_width = imagesx($source);
    $source_height = imagesy($source);
    $scale = min(1, 420 / max($source_width, $source_height));
    $width = max(1, (int) round($source_width * $scale));
    $height = max(1, (int) round($source_height * $scale));
    $thumbnail = imagecreatetruecolor($width, $height);
    imagealphablending($thumbnail, false);
    imagesavealpha($thumbnail, true);
    $transparent = imagecolorallocatealpha($thumbnail, 0, 0, 0, 127);
    imagefill($thumbnail, 0, 0, $transparent);
    imagecopyresampled($thumbnail, $source, 0, 0, 0, 0, $width, $height, $source_width, $source_height);
    ob_start();
    $encoded = imagepng($thumbnail, null, 7);
    $png = ob_get_clean();
    imagedestroy($source);
    imagedestroy($thumbnail);
    if (!$encoded || !is_string($png)) return '';
    return 'data:image/png;base64,' . base64_encode($png);
};

$school_logo = $image_data_uri('assets/images/favicon.png');
$student_profile_path = trim((string) ($student['profile_image'] ?? ''));
$student_photo = $image_data_uri($student_profile_path);
if ($student_photo === '') {
    error_log('Student ID card blocked because the student profile photo is missing or unreadable. Student ID: ' . $student_id);
    http_response_code(422);
    exit('A student profile photo is required to download this ID card. Add a clear JPG, PNG, or WebP photo from the student profile, then download the card again.');
}

try {
    $qr_result = (new Endroid\QrCode\Builder\Builder(
        writer: new Endroid\QrCode\Writer\PngWriter(),
        data: $scan_url,
        encoding: new Endroid\QrCode\Encoding\Encoding('UTF-8'),
        errorCorrectionLevel: Endroid\QrCode\ErrorCorrectionLevel::High,
        size: 360,
        margin: 8
    ))->build();
    $qr_data_uri = $qr_result->getDataUri();

    $photo_markup = '<img class="student-photo" src="' . $student_photo . '" alt="">';
    $logo_markup = static function (string $position) use ($school_logo): string {
        $class = 'school-logo school-logo-' . $position;
        return $school_logo !== ''
            ? '<img class="' . $class . '" src="' . $school_logo . '" alt="">'
            : '<div class="school-logo-fallback school-logo-' . $position . '">NKUM</div>';
    };
    $document = '<!doctype html><html lang="en"><head><meta charset="UTF-8"><style>
        @page{size:A4 landscape;margin:0}
        *{box-sizing:border-box}
        html,body{margin:0;padding:0}
        body{background:#fff;font-family:"DejaVu Sans",Arial,sans-serif;color:#211916}
        .sheet{padding-top:78mm;text-align:center;width:296mm}
        .card{background:#fff8e6;border:1mm solid #68000a;border-radius:4mm;display:inline-block;height:54mm;margin:0 3mm;overflow:hidden;position:relative;text-align:left;vertical-align:top;width:85.6mm}
        .card-header{background:#71000b;color:#fff;height:12mm;padding:1mm 11mm;position:relative;text-align:center}
        .card-header:after{background:#e8b916;border-radius:50% 50% 0 0;bottom:-.7mm;content:"";height:1.7mm;left:-4%;position:absolute;width:108%}
        .school-logo{background:#fff;border-radius:50%;height:8mm;object-fit:contain;padding:.3mm;position:absolute;top:1.2mm;width:8mm}
        .school-logo-left{left:1.5mm}
        .school-logo-right{right:1.5mm}
        .school-logo-fallback{background:#fff4d0;border:1px solid #e8bd24;border-radius:50%;color:#71000b;font-size:5pt;font-weight:bold;height:8mm;line-height:8mm;position:absolute;text-align:center;top:1.2mm;width:8mm}
        .school-logo-fallback.school-logo-left{left:1.5mm}
        .school-logo-fallback.school-logo-right{right:1.5mm}
        .school-name{font-size:7.5pt;font-weight:900;line-height:1.1;margin-top:.4mm;white-space:nowrap}
        .school-subtitle{color:#ffe28c;font-size:5pt;font-weight:bold;letter-spacing:.35pt;margin-top:.7mm}
        .front-body{height:40mm;position:relative}
        .front-main{height:36mm;padding:2mm 3mm}
        .student-photo{background:#eee3cf;border:1mm solid #71000b;border-radius:2mm;float:left;height:32mm;margin-right:3mm;object-fit:cover;object-position:center;width:24mm}
        .details{overflow:hidden;padding-top:2mm}
        .field{margin-bottom:.55mm}
        .label{background:#71000b;border-radius:1.3mm;color:#fff;font-size:4.8pt;font-weight:900;letter-spacing:.2pt;padding:.25mm 1mm;text-transform:uppercase}
        .value{background:#fff;border:.35mm solid #e2a700;border-radius:1.4mm;color:#191513;font-size:7pt;font-weight:900;line-height:1.15;margin-top:.3mm;overflow-wrap:anywhere;padding:.35mm 1mm}
        .student-id{font-size:7pt}
        .admission-date{font-size:6pt}
        .headmaster-contact{border-top:.35mm solid #e2a700;margin-top:.6mm;padding-top:.45mm}
        .headmaster-label{color:#71000b;font-size:4.2pt;font-weight:900;letter-spacing:.2pt}
        .headmaster-value{color:#211916;font-size:4.2pt;line-height:1.1;margin-top:.3mm;overflow-wrap:anywhere}
        .front-footer{background:#71000b;border-top:.7mm solid #e2a700;bottom:0;color:#fff4df;font-family:"DejaVu Serif",Georgia,serif;font-size:5pt;font-style:italic;font-weight:bold;height:4mm;left:0;line-height:3.3mm;position:absolute;text-align:center;width:100%}
        .back{background:#fff8e6}
        .back-header{background:#71000b;color:#fff;height:7mm;padding:.3mm 9mm;position:relative;text-align:center}
        .back-header .school-logo{height:5.8mm;top:.5mm;width:5.8mm}
        .back-header .school-logo-left{left:1.5mm}
        .back-header .school-logo-right{right:1.5mm}
        .back-header .school-logo-fallback{height:5.8mm;line-height:5.8mm;top:.5mm;width:5.8mm}
        .back-header .school-logo-fallback.school-logo-left{left:1.5mm}
        .back-header .school-logo-fallback.school-logo-right{right:1.5mm}
        .back-header .school-name{display:block;font-size:6.5pt;line-height:6mm;margin:0;white-space:nowrap}
        .back-qr-frame{background:#fff;border:1mm solid #e2a700;border-radius:2.5mm;height:33mm;margin:1mm auto;padding:.7mm;width:33mm}
        .back-qr{display:block;height:100%;width:100%}
        .scan-label{background:#71000b;border:.5mm solid #e2a700;border-radius:1.6mm;color:#fff;font-size:5.2pt;font-weight:900;line-height:1.2;margin:0 auto;padding:.5mm;text-align:center;width:67mm}
        .back-footer{background:#71000b;border-top:.5mm solid #e2a700;bottom:0;color:#fff4df;font-family:"DejaVu Serif",Georgia,serif;font-size:5pt;font-style:italic;font-weight:bold;height:4mm;left:0;line-height:3.3mm;position:absolute;text-align:center;width:100%}
    </style></head><body><main class="sheet">
        <section class="card front">
            <header class="card-header">' . $logo_markup('left') . $logo_markup('right') . '<div class="school-name">NKUM A.W.M.A \'B\' BASIC SCHOOL</div><div class="school-subtitle">KNOWLEDGE IS POWER</div></header>
            <div class="front-body">
                <div class="front-main">' . $photo_markup . '<div class="details">
                    <div class="field"><span class="label">Name</span><div class="value">' . $escape($student_name) . '</div></div>
                    <div class="field"><span class="label">Student ID</span><div class="value student-id">' . $escape($student['admission_number'] ?? '') . '</div></div>
                    <div class="field"><span class="label">Date of Admission</span><div class="value admission-date">' . $escape($admission_date) . '</div></div>
                    <div class="headmaster-contact">
                        <div class="headmaster-label">HEADMASTER CONTACT</div>
                        <div class="headmaster-value"><strong>Email:</strong> ' . $escape($headmaster['email'] ?? 'Not provided') . '</div>
                        <div class="headmaster-value"><strong>Contact:</strong> ' . $escape($headmaster['contact'] ?? 'Not provided') . '</div>
                    </div>
                </div></div>
                <footer class="front-footer">Together for a Brighter Future</footer>
            </div>
        </section>
        <section class="card back">
            <header class="back-header">' . $logo_markup('left') . $logo_markup('right') . '<span class="school-name">NKUM A.W.M.A \'B\' BASIC SCHOOL</span></header>
            <div class="back-qr-frame"><img class="back-qr" src="' . $qr_data_uri . '" alt="Parent Portal QR code"></div>
            <div class="scan-label">SCAN TO VIEW STUDENT INFORMATION</div>
            <footer class="back-footer">Knowledge is Power</footer>
        </section>
    </main></body></html>';

    $options = new Dompdf\Options();
    $options->setIsRemoteEnabled(false);
    $options->setChroot($app_root);
    $pdf = new Dompdf\Dompdf($options);
    $pdf->setPaper('A4', 'landscape');
    $pdf->loadHtml($document, 'UTF-8');
    $pdf->render();
    $safe_id = preg_replace('/[^A-Za-z0-9_-]/', '-', (string) ($student['admission_number'] ?? 'student'));
    $preview = filter_input(INPUT_GET, 'preview', FILTER_VALIDATE_BOOLEAN) === true;
    $pdf->stream('student-id-' . $safe_id . '.pdf', ['Attachment' => !$preview]);
} catch (Throwable $error) {
    error_log('Parent student ID card generation failed: ' . $error->getMessage());
    http_response_code(500);
    exit('The student ID card could not be generated. Please try again later.');
}
