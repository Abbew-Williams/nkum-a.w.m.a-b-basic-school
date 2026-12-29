<?php
session_start();
require_once __DIR__ . '/../../db/db_connect.php';
require_once __DIR__ . '/../../staff/includes/auth_functions.php';
require_once __DIR__ . '/../../includes/parent_portal.php';

$student_id = filter_input(INPUT_GET, 'student_id', FILTER_VALIDATE_INT) ?: 0;
if (empty($_SESSION['parent_id'])) {
    $return_to = 'parent/children/child.php?student_id=' . $student_id;
    header('Location: ../../index.php?view=login&role=parent&return_to=' . rawurlencode($return_to) . '#parentLoginModal');
    exit;
}

function parent_child_escape($value): string
{
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}

$parent_stmt = $pdo->prepare('SELECT email, name, contact, student_id, profile_image, role, must_change_password FROM parents WHERE id = ? LIMIT 1');
$parent_stmt->execute([(int) $_SESSION['parent_id']]);
$parent = $parent_stmt->fetch();
$accessible_student_ids = $parent ? parent_portal_accessible_student_ids($pdo, $parent) : [];

$child = null;
if ($parent && $student_id > 0 && in_array($student_id, $accessible_student_ids, true)) {
    $child_stmt = $pdo->prepare("SELECT s.id, s.class_id, s.first_name, s.middle_name, s.last_name, s.admission_number, s.profile_image,
            s.date_of_birth, s.admission_date, s.created_at, s.gender, s.status, s.location,
            s.father_name, s.father_email, s.father_contact, s.mother_name, s.mother_email, s.mother_contact,
            c.class_name, u.full_name AS teacher_name,
            u.email AS teacher_email, u.contact AS teacher_contact
        FROM students s
        LEFT JOIN classes c ON c.id = s.class_id
        LEFT JOIN users u ON u.id = COALESCE(
            (SELECT ta.teacher_id
             FROM teacher_assignments ta
             INNER JOIN users assigned_teacher ON assigned_teacher.id = ta.teacher_id
                 AND assigned_teacher.role = 'teacher' AND assigned_teacher.status = 'active'
             WHERE ta.class_id = s.class_id AND ta.assignment_type = 'class_teacher'
                 AND ta.is_active = 1 AND (ta.end_date IS NULL OR ta.end_date >= CURRENT_DATE())
             ORDER BY ta.start_date DESC, ta.teacher_id DESC
             LIMIT 1),
            c.teacher_id
        ) AND u.role = 'teacher' AND u.status = 'active'
        WHERE s.id = ? AND s.status = 'active'
        LIMIT 1");
    $child_stmt->execute([$student_id]);
    $child = $child_stmt->fetch();
}
$headmaster = null;
if ($child) {
    $headmaster_stmt = $pdo->query("SELECT full_name, email, contact FROM users
        WHERE role IN ('headmaster', 'super_admin') AND status = 'active'
        ORDER BY CASE WHEN role = 'headmaster' THEN 0 ELSE 1 END, full_name
        LIMIT 1");
    $headmaster = $headmaster_stmt->fetch(PDO::FETCH_ASSOC) ?: null;
}

$student_options = [];
if ($accessible_student_ids) {
    $placeholders = implode(',', array_fill(0, count($accessible_student_ids), '?'));
    $students_stmt = $pdo->prepare("SELECT s.id, s.first_name, s.middle_name, s.last_name, c.class_name
        FROM students s LEFT JOIN classes c ON c.id = s.class_id
        WHERE s.id IN ($placeholders) AND s.status = 'active'
        ORDER BY s.first_name, s.last_name");
    $students_stmt->execute($accessible_student_ids);
    $student_options = $students_stmt->fetchAll(PDO::FETCH_ASSOC);
}

if (!$child) {
    http_response_code(404);
    $page_error = 'Child record not found or not linked to your account.';
}

if (empty($_SESSION['parent_csrf'])) {
    $_SESSION['parent_csrf'] = bin2hex(random_bytes(32));
}
$photo_error = '';
$photo_success = (string) ($_SESSION['parent_child_photo_success'] ?? '');
unset($_SESSION['parent_child_photo_success']);

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    try {
        if (!$child) throw new RuntimeException('Child record not found or not linked to your account.');
        if (!hash_equals($_SESSION['parent_csrf'], (string) ($_POST['csrf_token'] ?? ''))) {
            throw new RuntimeException('Your session has expired. Please try again.');
        }
        if (($_POST['action'] ?? '') !== 'update_child_photo') {
            throw new RuntimeException('The requested profile update is invalid.');
        }

        $image = $_FILES['profile_image'] ?? null;
        if (!is_array($image) || ($image['error'] ?? UPLOAD_ERR_NO_FILE) === UPLOAD_ERR_NO_FILE) {
            throw new RuntimeException('Choose a profile picture to upload.');
        }
        if (($image['error'] ?? UPLOAD_ERR_OK) !== UPLOAD_ERR_OK || (int) ($image['size'] ?? 0) > 5 * 1024 * 1024) {
            throw new RuntimeException('Profile picture must be an image no larger than 5 MB.');
        }
        $image_mime = (new finfo(FILEINFO_MIME_TYPE))->file($image['tmp_name']);
        $allowed_images = ['image/jpeg' => 'jpg', 'image/png' => 'png', 'image/webp' => 'webp'];
        $image_info = @getimagesize($image['tmp_name']);
        if (!isset($allowed_images[$image_mime]) || !$image_info || ($image_info['mime'] ?? '') !== $image_mime) {
            throw new RuntimeException('Use a valid JPG, PNG, or WebP profile picture.');
        }

        $upload_directory = __DIR__ . '/../../uploads/profile';
        if (!is_dir($upload_directory) && !mkdir($upload_directory, 0755, true)) {
            throw new RuntimeException('Could not prepare the profile picture folder.');
        }
        $profile_image = 'uploads/profile/' . bin2hex(random_bytes(16)) . '.' . $allowed_images[$image_mime];
        if (!move_uploaded_file($image['tmp_name'], __DIR__ . '/../../' . $profile_image)) {
            throw new RuntimeException('Could not save the profile picture.');
        }

        $update_stmt = $pdo->prepare("UPDATE students SET profile_image = ?, updated_at = NOW() WHERE id = ? AND status = 'active'");
        $update_stmt->execute([$profile_image, (int) $child['id']]);
        if ($update_stmt->rowCount() !== 1) {
            throw new RuntimeException('The child profile picture could not be updated.');
        }

        $_SESSION['parent_child_photo_success'] = 'Child profile picture updated.';
        header('Location: child.php?student_id=' . rawurlencode((string) $student_id));
        exit;
    } catch (Throwable $error) {
        $photo_error = $error->getMessage();
    }
}

$child_name = $child ? trim($child['first_name'] . ' ' . $child['middle_name'] . ' ' . $child['last_name']) : 'Child portal';
$admission_date = '';
if ($child) {
    $admission_date_value = trim((string) ($child['admission_date'] ?? ''));
    if ($admission_date_value === '') $admission_date_value = trim((string) ($child['created_at'] ?? ''));
    $admission_timestamp = $admission_date_value !== '' ? strtotime($admission_date_value) : false;
    $admission_date = $admission_timestamp !== false ? date('d M Y', $admission_timestamp) : 'Not provided';
}
$age = '';
if ($child && !empty($child['date_of_birth'])) {
    try { $age = (new DateTime($child['date_of_birth']))->diff(new DateTime('today'))->y; } catch (Throwable $e) { $age = ''; }
}
$photo = '';
if ($child && !empty($child['profile_image'])) {
    $photo = gss_url(ltrim($child['profile_image'], '/\\'));
} elseif (!empty($parent['profile_image'])) {
    $photo = gss_url(ltrim($parent['profile_image'], '/\\'));
}
$posts = [];
if ($child) {
    try {
        $posts_stmt = $pdo->prepare('SELECT caption, media_path, media_mime, created_at FROM teacher_posts WHERE student_id = ? ORDER BY created_at DESC LIMIT 30');
        $posts_stmt->execute([(int) $child['id']]);
        $posts = $posts_stmt->fetchAll(PDO::FETCH_ASSOC);
    } catch (Throwable $e) {
        $posts = [];
    }
}
$reports = [];
$reports_error = '';
if ($child) {
    try {
        $reports_stmt = $pdo->prepare('SELECT id, title, report_html, created_at FROM parent_report_cards WHERE student_id = ? ORDER BY created_at DESC');
        $reports_stmt->execute([(int) $child['id']]);
        $reports = $reports_stmt->fetchAll(PDO::FETCH_ASSOC);
    } catch (Throwable $error) {
        error_log('Parent child report list error: ' . $error->getMessage());
        $reports_error = 'Academic reports could not be loaded. Please try again later.';
    }
}
?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= parent_child_escape($child_name) ?> | Parent Portal</title>
    <link rel="icon" type="image/png" href="<?= e(gss_url('assets/images/favicon.png')) ?>">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="../../assets/css/premium.css" rel="stylesheet">
    <link href="../assets/css/parent.css" rel="stylesheet">
    <link href="child.css?v=4" rel="stylesheet">
    <style>
        .child-profile-trigger { background: none; border: 0; border-radius: 20px; cursor: pointer; flex: 0 0 auto; line-height: 0; padding: 0; position: relative; }
        .child-profile-trigger:focus-visible { outline: 3px solid #c49a50; outline-offset: 4px; }
        .child-profile-photo-action { align-items: center; background: #3b2418; border: 2px solid #fff; border-radius: 50%; bottom: .35rem; color: #fff; display: flex; height: 34px; justify-content: center; position: absolute; right: .35rem; width: 34px; }
        .profile-photo-dialog { border: 0; border-radius: 14px; box-shadow: 0 20px 60px rgba(0,0,0,.28); max-height: 94vh; max-width: calc(100vw - 2rem); overflow: auto; padding: 0; width: 390px; }
        .profile-photo-dialog::backdrop { background: rgba(42,25,17,.72); }
        .profile-photo-dialog-header { align-items: center; background: #faf8f4; border-bottom: 1px solid #e6ded2; display: flex; justify-content: space-between; padding: .8rem 1rem; }
        .profile-photo-dialog-header h2 { font-size: 1rem; font-weight: 700; margin: 0; }
        .profile-photo-dialog-body { padding: 1rem; }
        .profile-photo-dialog.is-viewing { width: min(1000px, 94vw); }
        .profile-photo-view { display: block; height: auto; margin: auto; max-height: 75vh; max-width: 100%; object-fit: contain; width: auto; }
        .child-report-content .student-details-summary { align-items: center; display: flex; gap: 14px; }
        .child-report-content .student-details-summary > table { flex: 1; min-width: 0 !important; }
        .child-report-content .student-position-detail { flex: 0 0 auto; margin: 0; text-align: right; }
        .child-report-content .student-position-detail > span { background: #f5f0e8; border: 1px solid #d5cabc; border-radius: 999px; color: #3b2418; display: inline-block; font-size: .78rem; font-weight: 800; padding: 6px 10px; white-space: nowrap; }
        .child-report-content .student-position-detail > .student-promotion-summary { background: transparent; border: 0; border-radius: 0; color: #3b2418; display: block; font-size: .78rem; font-weight: 800; margin: 0 0 4px; padding: 0; }
        .child-report-list { display: grid; gap: 1rem; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); }
        .child-report-item { min-width: 0; padding: 1rem !important; }
        .child-report-preview-trigger { background: #faf8f4; border: 1px solid #e6ded2; border-radius: 10px; color: #3b2418; cursor: pointer; display: block; font: inherit; overflow: hidden; padding: .65rem; text-align: left; width: 100%; }
        .child-report-preview-trigger:hover, .child-report-preview-trigger:focus-visible { border-color: #c49a50; box-shadow: 0 0 0 3px rgba(196,154,80,.18); outline: none; }
        .child-report-preview-frame { background: #fff; border: 1px solid #eee8df; border-radius: 6px; display: block; height: 220px; overflow: hidden; position: relative; width: 100%; }
        .child-report-preview-content { display: block; height: 100%; position: relative; width: 100%; }
        .child-report-preview-content > .report-card { left: 0; max-width: none !important; position: absolute; top: 0; transform-origin: top left; width: 1000px !important; }
        .child-report-preview-label { color: #3b2418; display: block; font-size: .82rem; font-weight: 800; margin-top: .6rem; text-align: center; }
        .child-report-view-modal { border: 0; border-radius: 14px; box-shadow: 0 20px 60px rgba(0,0,0,.28); max-height: 92vh; max-width: none; padding: 0; width: min(1100px, 96vw); }
        .child-report-view-modal::backdrop { background: rgba(42,25,17,.76); }
        .child-report-view-modal-header { align-items: center; background: #faf8f4; border-bottom: 1px solid #e6ded2; display: flex; justify-content: space-between; padding: .8rem 1rem; }
        .child-report-view-modal-header h2 { color: #3b2418; font: 700 1rem Georgia,serif; margin: 0; }
        .child-report-view-modal-close { align-items: center; background: #f5f0e8; border: 0; border-radius: 7px; color: #3b2418; cursor: pointer; display: inline-flex; height: 40px; justify-content: center; width: 40px; }
        .child-report-view-modal-content { max-height: calc(92vh - 60px); overflow: auto; padding: 1rem; }
        @media screen and (max-width: 620px) {
            .child-report-content .student-details-summary { display: block; }
            .child-report-content .student-details-summary > table { display: block; width: 100% !important; }
            .child-report-content .student-position-detail { display: inline-block; margin-top: 8px; text-align: left; }
            .child-report-view-modal { border-radius: 10px; max-height: 96vh; width: 96vw; }
            .child-report-view-modal-content { max-height: calc(96vh - 58px); padding: .6rem; }
            .child-report-preview-frame { height: 190px; }
        }
    </style>
    <script src="<?= e(gss_url('assets/js/modal-backdrop-close.js')) ?>" defer></script>
    <script src="../assets/js/parent.js" defer></script>
</head>
<body class="parent-child-portal">
<main class="parent-shell px-3 px-md-4">
    <header class="child-portal-header d-flex justify-content-between align-items-center mb-4">
        <div class="child-portal-brand">
            <div class="text-uppercase small fw-bold text-secondary">NKUM A.W.M.A 'B' Basic School</div>
            <div class="child-portal-title-row">
                <h1 class="h3 mb-0">Child Portal</h1>
                <a class="child-library-link" href="<?= e(gss_url('library.php?student_id=' . (int) $student_id)) ?>"><i class="bi bi-book" aria-hidden="true"></i><span>Library</span></a>
            </div>
        </div>
        <?php if ($student_options): ?>
            <label class="visually-hidden" for="studentPortalSelector">Select a student portal</label>
            <select class="form-select form-select-sm w-auto child-portal-selector" id="studentPortalSelector" aria-label="Select a student portal">
                <?php foreach ($student_options as $student_option): ?>
                    <?php $option_name = trim($student_option['first_name'] . ' ' . $student_option['middle_name'] . ' ' . $student_option['last_name']); ?>
                    <option value="<?= (int) $student_option['id'] ?>" <?= (int) $student_option['id'] === $student_id ? 'selected' : '' ?>><?= parent_child_escape($option_name . ($student_option['class_name'] ? ' — ' . $student_option['class_name'] : '')) ?></option>
                <?php endforeach; ?>
            </select>
        <?php else: ?>
            <a class="btn btn-outline-secondary btn-sm child-portal-selector" href="../dashboard.php"><i class="bi bi-arrow-left"></i> Back to student portal</a>
        <?php endif; ?>
    </header>
    <?php if (!$child): ?>
        <section class="parent-card p-4"><h2 class="h5">Child unavailable</h2><p class="text-secondary mb-0"><?= parent_child_escape($page_error) ?></p></section>
    <?php else: ?>
        <section class="parent-card p-4 p-md-5 mb-4">
            <div class="child-overview-row d-flex align-items-center gap-3 gap-md-4">
                <button class="child-profile-trigger" id="profilePhotoTrigger" type="button" aria-label="View or change profile picture" aria-haspopup="dialog">
                    <?php if ($photo): ?><img class="child-profile-photo" src="<?= parent_child_escape($photo) ?>" alt=""><?php else: ?><span class="child-profile-photo d-flex align-items-center justify-content-center fs-2"><i class="bi bi-person"></i></span><?php endif; ?>
                    <span class="child-profile-photo-action" aria-hidden="true"><i class="bi bi-camera-fill"></i></span>
                </button>
                <div class="child-overview-copy"><div class="text-uppercase small fw-bold text-secondary">Student overview</div><h2 class="h3 mb-1"><?= parent_child_escape($child_name) ?></h2><p class="text-secondary mb-0"><?= parent_child_escape($child['class_name'] ?: 'Class not assigned') ?> �� <?= parent_child_escape(ucfirst($child['status'])) ?></p></div>
            </div>
            <div class="child-id-card-actions">
                <?php if (trim((string) ($child['profile_image'] ?? '')) !== ''): ?>
                    <a class="btn btn-danger" href="id-card.php?student_id=<?= (int) $child['id'] ?>"><i class="bi bi-person-vcard" aria-hidden="true"></i> Download student ID card (PDF)</a>
                    <span>Print at actual card size; scanning the QR code opens the student's mobile card page.</span>
                <?php else: ?>
                    <span class="text-danger small" role="status">Student photo is missing. Use the profile picture above to upload the student's photo before downloading the ID card.</span>
                <?php endif; ?>
            </div>
            <?php if ($photo_success): ?><span class="visually-hidden" role="status"><?= parent_child_escape($photo_success) ?></span><?php endif; ?>
            <form class="d-none" id="childProfilePhotoForm" method="post" enctype="multipart/form-data">
                <input type="hidden" name="csrf_token" value="<?= parent_child_escape($_SESSION['parent_csrf']) ?>">
                <input type="hidden" name="action" value="update_child_photo">
                <input type="file" id="childProfileImage" name="profile_image" accept="image/jpeg,image/png,image/webp" required>
            </form>
        </section>
        <section class="parent-card p-4">
            <h2 class="h5 mb-4">Student details</h2>
            <div class="row g-4 child-details-grid">
                <div class="col-sm-6 col-lg-3"><div class="small text-secondary">Student ID</div><strong><?= parent_child_escape($child['admission_number']) ?></strong></div>
                <div class="col-sm-6 col-lg-3"><div class="small text-secondary">Class</div><strong><?= parent_child_escape($child['class_name'] ?: 'Not assigned') ?></strong></div>
                <div class="col-sm-6 col-lg-3"><div class="small text-secondary">Date of admission</div><strong><?= parent_child_escape($admission_date) ?></strong></div>
                <div class="col-sm-6 col-lg-3"><div class="small text-secondary">Date of birth</div><strong><?= parent_child_escape($child['date_of_birth'] ?: 'Not provided') ?></strong></div>
                <div class="col-sm-6 col-lg-3"><div class="small text-secondary">Age</div><strong><?= $age !== '' ? (int) $age . ' years' : 'Not provided' ?></strong></div>
                <div class="col-sm-6 col-lg-3"><div class="small text-secondary">Gender</div><strong><?= parent_child_escape($child['gender'] ?: 'Not provided') ?></strong></div>
                <div class="col-sm-6 col-lg-3"><div class="small text-secondary">Location</div><strong><?= parent_child_escape($child['location'] ?: 'Not provided') ?></strong></div>
                <div class="col-sm-6 col-lg-3"><div class="small text-secondary">Class teacher</div><strong><?= parent_child_escape($child['teacher_name'] ?: 'Not assigned') ?></strong></div>
                <div class="col-sm-6 col-lg-3 child-detail-wide"><div class="small text-secondary">Teacher email</div><strong><?= parent_child_escape($child['teacher_email'] ?: 'Not provided') ?></strong></div>
                <div class="col-sm-6 col-lg-3"><div class="small text-secondary">Teacher contact</div><strong><?= parent_child_escape($child['teacher_contact'] ?: 'Not provided') ?></strong></div>
                <div class="col-sm-6 col-lg-3"><div class="small text-secondary">Status</div><strong><?= parent_child_escape(ucfirst($child['status'])) ?></strong></div>
            </div>
        </section>
        <section class="parent-card p-4 mt-4">
            <h2 class="h5 mb-2">Parent and school contacts</h2>
            <p class="small text-secondary mb-4">These details are visible only after signing in to the Parent Portal.</p>
            <div class="row g-4 child-details-grid">
                <div class="col-sm-6 col-lg-4"><div class="small text-secondary">Father / guardian</div><strong><?= parent_child_escape($child['father_name'] ?: 'Not provided') ?></strong><strong><?= parent_child_escape($child['father_email'] ?: 'Email not provided') ?></strong><strong><?= parent_child_escape($child['father_contact'] ?: 'Contact not provided') ?></strong></div>
                <div class="col-sm-6 col-lg-4"><div class="small text-secondary">Mother / guardian</div><strong><?= parent_child_escape($child['mother_name'] ?: 'Not provided') ?></strong><strong><?= parent_child_escape($child['mother_email'] ?: 'Email not provided') ?></strong><strong><?= parent_child_escape($child['mother_contact'] ?: 'Contact not provided') ?></strong></div>
                <div class="col-sm-6 col-lg-4"><div class="small text-secondary">Class teacher</div><strong><?= parent_child_escape($child['teacher_name'] ?: 'Not assigned') ?></strong><strong><?= parent_child_escape($child['teacher_email'] ?: 'Email not provided') ?></strong><strong><?= parent_child_escape($child['teacher_contact'] ?: 'Contact not provided') ?></strong></div>
                <div class="col-sm-6 col-lg-4"><div class="small text-secondary">Headmaster</div><strong><?= parent_child_escape($headmaster['full_name'] ?? 'Not provided') ?></strong><strong><?= parent_child_escape($headmaster['email'] ?? 'Email not provided') ?></strong><strong><?= parent_child_escape($headmaster['contact'] ?? 'Contact not provided') ?></strong></div>
            </div>
        </section>
        <section class="parent-card p-4 mb-4">
            <h2 class="h5 mb-4">Academic reports</h2>
            <?php if ($reports_error): ?>
                <p class="text-danger mb-0" role="alert"><?= parent_child_escape($reports_error) ?></p>
            <?php elseif (!$reports): ?>
                <p class="text-secondary mb-0">No report cards have been sent to your parent account yet.</p>
            <?php else: ?>
                <div class="child-report-list">
                    <?php foreach ($reports as $report): ?>
                        <article class="parent-card child-report-item">
                            <div class="mb-3">
                                <h3 class="h6 mb-1"><?= parent_child_escape($report['title']) ?></h3>
                                <small class="text-secondary">Sent <?= parent_child_escape(date('d M Y, h:i A', strtotime($report['created_at']))) ?></small>
                            </div>
                            <button class="child-report-preview-trigger" type="button" aria-haspopup="dialog">
                                <div class="child-report-preview-frame"><div class="child-report-preview-content" aria-hidden="true"></div></div>
                                <span class="child-report-preview-label">Click to view report</span>
                            </button>
                            <template class="child-report-template"><?= $report['report_html'] ?></template>
                        </article>
                    <?php endforeach; ?>
                </div>
            <?php endif; ?>
        </section>
        <section class="parent-card p-4 mt-4">
            <div class="child-section-heading d-flex justify-content-between align-items-center mb-4"><h2 class="h5 mb-0">Posts from school</h2><span class="small text-secondary">Pictures and videos</span></div>
            <?php if (!$posts): ?><p class="text-secondary mb-0">No posts have been shared for this child yet.</p><?php else: ?><div class="child-gallery"><?php foreach ($posts as $post): ?><article class="gallery-item">                                                <?php if (str_starts_with($post['media_mime'], 'video/')): ?><video class="gallery-media" controls preload="metadata" playsinline><source src="../../<?= parent_child_escape($post['media_path']) ?>" type="<?= parent_child_escape($post['media_mime']) ?>"></video><?php else: ?><img class="gallery-media" src="../../<?= parent_child_escape($post['media_path']) ?>" alt="Post from school" loading="lazy"><?php endif; ?><div class="gallery-caption"><?php if ($post['caption']): ?><p><?= nl2br(parent_child_escape($post['caption'])) ?></p><?php endif; ?><small><?= parent_child_escape(date('d M Y, h:i A', strtotime($post['created_at']))) ?></small></div></article><?php endforeach; ?></div><?php endif; ?>
        </section>
    <?php endif; ?>
</main>
<script>
    const studentPortalSelector = document.getElementById('studentPortalSelector');
    if (studentPortalSelector) {
        studentPortalSelector.addEventListener('change', () => {
            window.location.href = 'child.php?student_id=' + encodeURIComponent(studentPortalSelector.value);
        });
    }
</script>
<?php if ($child): ?>
    <dialog class="profile-photo-dialog" id="profilePhotoDialog" aria-labelledby="profilePhotoDialogTitle">
        <div class="profile-photo-dialog-header">
            <h2 id="profilePhotoDialogTitle">Profile picture</h2>
            <button class="btn-close" id="profilePhotoDialogClose" type="button" aria-label="Close"></button>
        </div>
        <div class="profile-photo-dialog-body" id="profilePhotoActions">
            <?php if ($photo): ?><button class="btn btn-outline-secondary w-100 mb-2" id="viewProfilePhoto" type="button"><i class="bi bi-eye"></i> View photo</button><?php endif; ?>
            <button class="btn btn-primary w-100" id="changeProfilePhoto" type="button"><i class="bi bi-camera"></i> Change photo</button>
            <p class="small text-secondary mt-2 mb-0">JPG, PNG, or WebP; maximum 5 MB.</p>
            <?php if ($photo_error): ?><div class="alert alert-danger mt-3 mb-0" role="alert"><?= parent_child_escape($photo_error) ?></div><?php endif; ?>
        </div>
        <?php if ($photo): ?>
            <div class="profile-photo-dialog-body text-center d-none" id="profilePhotoViewer">
                <img class="profile-photo-view" src="<?= parent_child_escape($photo) ?>" alt="<?= parent_child_escape($child_name) ?> profile picture">
                <button class="btn btn-outline-secondary w-100 mt-3" id="backToProfilePhotoActions" type="button">Back</button>
            </div>
        <?php endif; ?>
    </dialog>
    <script>
        const profilePhotoDialog = document.getElementById('profilePhotoDialog');
        const profilePhotoActions = document.getElementById('profilePhotoActions');
        const profilePhotoViewer = document.getElementById('profilePhotoViewer');
        const profilePhotoForm = document.getElementById('childProfilePhotoForm');
        const profilePhotoInput = document.getElementById('childProfileImage');

        document.getElementById('profilePhotoTrigger').addEventListener('click', () => profilePhotoDialog.showModal());
        document.getElementById('profilePhotoDialogClose').addEventListener('click', () => profilePhotoDialog.close());
        document.getElementById('changeProfilePhoto').addEventListener('click', () => {
            profilePhotoDialog.close();
            profilePhotoInput.click();
        });
        profilePhotoInput.addEventListener('change', () => {
            if (profilePhotoInput.files.length) profilePhotoForm.requestSubmit();
        });
        <?php if ($photo): ?>
        document.getElementById('viewProfilePhoto').addEventListener('click', () => {
            profilePhotoActions.classList.add('d-none');
            profilePhotoViewer.classList.remove('d-none');
            profilePhotoDialog.classList.add('is-viewing');
        });
        document.getElementById('backToProfilePhotoActions').addEventListener('click', () => {
            profilePhotoViewer.classList.add('d-none');
            profilePhotoActions.classList.remove('d-none');
            profilePhotoDialog.classList.remove('is-viewing');
        });
        <?php endif; ?>
        profilePhotoDialog.addEventListener('close', () => {
            profilePhotoActions.classList.remove('d-none');
            if (profilePhotoViewer) profilePhotoViewer.classList.add('d-none');
            profilePhotoDialog.classList.remove('is-viewing');
        });
        profilePhotoDialog.addEventListener('click', event => {
            if (event.target === profilePhotoDialog) profilePhotoDialog.close();
        });
        <?php if ($photo_error): ?>profilePhotoDialog.showModal();<?php endif; ?>
    </script>
    <dialog class="child-report-view-modal" id="childReportViewModal" aria-labelledby="childReportViewModalTitle">
        <div class="child-report-view-modal-header">
            <h2 id="childReportViewModalTitle">Student report</h2>
            <button class="child-report-view-modal-close" type="button" aria-label="Close report"><i class="bi bi-x-lg"></i></button>
        </div>
        <div class="child-report-view-modal-content" id="childReportViewModalContent"></div>
    </dialog>
    <script>
        const childReportModal = document.getElementById('childReportViewModal');
        const childReportModalTitle = document.getElementById('childReportViewModalTitle');
        const childReportModalContent = document.getElementById('childReportViewModalContent');

        document.querySelectorAll('.child-report-item').forEach(entry => {
            const trigger = entry.querySelector('.child-report-preview-trigger');
            const template = entry.querySelector('.child-report-template');
            const preview = entry.querySelector('.child-report-preview-content');
            const title = entry.querySelector('h3');
            if (!trigger || !template || !preview) {
                throw new Error('An academic report preview is missing required content.');
            }

            preview.append(template.content.cloneNode(true));
            const previewCard = preview.querySelector('.report-card');
            if (previewCard) {
                requestAnimationFrame(() => {
                    const scale = Math.min(
                        (preview.clientWidth - 16) / previewCard.offsetWidth,
                        (preview.clientHeight - 16) / previewCard.offsetHeight
                    );
                    previewCard.style.left = Math.max(8, (preview.clientWidth - previewCard.offsetWidth * scale) / 2) + 'px';
                    previewCard.style.top = '8px';
                    previewCard.style.transform = 'scale(' + scale + ')';
                });
            } else {
                preview.textContent = 'Open to view full report';
            }

            trigger.setAttribute('aria-label', 'View report: ' + (title ? title.textContent.trim() : 'Student report'));
            trigger.addEventListener('click', () => {
                childReportModalTitle.textContent = title ? title.textContent.trim() : 'Student report';
                const content = document.createElement('div');
                content.className = 'child-report-content';
                content.append(template.content.cloneNode(true));
                childReportModalContent.replaceChildren(content);
                childReportModal.showModal();
            });
        });

        document.querySelector('.child-report-view-modal-close').addEventListener('click', () => childReportModal.close());
        childReportModal.addEventListener('click', event => {
            if (event.target === childReportModal) {
                const bounds = childReportModal.getBoundingClientRect();
                if (event.clientX < bounds.left || event.clientX > bounds.right || event.clientY < bounds.top || event.clientY > bounds.bottom) {
                    childReportModal.close();
                }
            }
        });
    </script>
<?php endif; ?>
</body>
</html>
