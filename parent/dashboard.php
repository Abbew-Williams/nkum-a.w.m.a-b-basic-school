<?php
session_start();
require_once __DIR__ . '/../db/db_connect.php';
require_once __DIR__ . '/../staff/includes/auth_functions.php';
require_once __DIR__ . '/../includes/parent_portal.php';

if (empty($_SESSION['parent_id'])) {
    header('Location: ../index.php#parentLoginModal');
    exit;
}

function parent_escape($value): string
{
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}

$parent_id = (int) $_SESSION['parent_id'];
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
$reset_flag_exists = (int) $pdo->query(
    "SELECT COUNT(*) FROM information_schema.columns
     WHERE table_schema = DATABASE() AND table_name = 'parents' AND column_name = 'password_reset_pending'"
)->fetchColumn() > 0;
if (!$reset_flag_exists) {
    $pdo->exec("ALTER TABLE parents ADD COLUMN password_reset_pending TINYINT(1) NOT NULL DEFAULT 0");
}

$parent_stmt = $pdo->prepare('SELECT id, name, email, contact, student_id, role, location, occupation, must_change_password, password_reset_pending FROM parents WHERE id = ? LIMIT 1');
$parent_stmt->execute([$parent_id]);
$parent = $parent_stmt->fetch();
if (!$parent) {
    $_SESSION = [];
    header('Location: ../index.php#parentLoginModal');
    exit;
}

if (empty($_SESSION['parent_csrf'])) {
    $_SESSION['parent_csrf'] = bin2hex(random_bytes(32));
}
$profile_error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    try {
        if (!hash_equals($_SESSION['parent_csrf'], $_POST['csrf_token'] ?? '')) {
            throw new RuntimeException('Your session has expired. Please try again.');
        }
        $name = trim($_POST['name'] ?? '');
        $contact = trim($_POST['contact'] ?? '');
        $location = trim($_POST['location'] ?? '');
        $occupation = trim($_POST['occupation'] ?? '');
        $email = trim($_POST['email'] ?? '');
        $new_password = (string) ($_POST['new_password'] ?? '');
        $confirm_password = (string) ($_POST['confirm_password'] ?? '');
        if ($name === '' || $contact === '' || $location === '' || $occupation === '') {
            throw new RuntimeException('Please complete all profile details.');
        }
        if ($email !== '' && !filter_var($email, FILTER_VALIDATE_EMAIL)) {
            throw new RuntimeException('Please enter a valid email address.');
        }
        if ((int) $parent['must_change_password'] === 1 && $new_password === '') {
            throw new RuntimeException('Please create a new password before continuing.');
        }
        $student_id = trim((string) ($parent['student_id'] ?? ''));
        if ($new_password !== '' && $student_id !== '' && hash_equals($student_id, $new_password)) {
            throw new RuntimeException('Choose a new password different from the student ID.');
        }
        if ($new_password !== '' && (strlen($new_password) < 8 || $new_password !== $confirm_password)) {
            throw new RuntimeException('New password and confirmation must match and be at least 8 characters.');
        }

        $fields = 'name = ?, email = ?, contact = ?, location = ?, occupation = ?, must_change_password = 0, password_reset_pending = 0';
        $params = [$name, $email !== '' ? $email : null, $contact, $location, $occupation];
        if ($new_password !== '') {
            $fields .= ', password = ?';
            $params[] = password_hash($new_password, PASSWORD_DEFAULT);
        }
        $params[] = $parent_id;
        $pdo->prepare("UPDATE parents SET {$fields}, updated_at = NOW() WHERE id = ?")->execute($params);
        $_SESSION['parent_name'] = $name;
        $_SESSION['parent_must_change_password'] = 0;
        header('Location: dashboard.php');
        exit;
    } catch (Throwable $e) {
        $profile_error = $e->getMessage();
    }
}

    $accessible_student_ids = parent_portal_accessible_student_ids($pdo, $parent);
    $children = [];
    if ($accessible_student_ids) {
        $placeholders = implode(',', array_fill(0, count($accessible_student_ids), '?'));
        $children_stmt = $pdo->prepare("SELECT s.id, s.first_name, s.middle_name, s.last_name, s.admission_number,
            CASE WHEN s.profile_image IS NOT NULL AND EXISTS (
                SELECT 1 FROM parents p
                WHERE p.profile_image = s.profile_image AND (
                    (p.student_id IS NOT NULL AND p.student_id = s.admission_number)
                    OR (p.email IS NOT NULL AND LOWER(TRIM(p.email)) = LOWER(TRIM(s.father_email)))
                    OR (p.email IS NOT NULL AND LOWER(TRIM(p.email)) = LOWER(TRIM(s.mother_email)))
                )
            ) THEN NULL ELSE s.profile_image END AS profile_image,
            s.date_of_birth, s.gender, s.status, c.class_name
            FROM students s LEFT JOIN classes c ON c.id = s.class_id
            WHERE s.id IN ($placeholders) AND s.status = 'active'
            ORDER BY s.first_name, s.last_name");
        $children_stmt->execute($accessible_student_ids);
        $children = $children_stmt->fetchAll(PDO::FETCH_ASSOC);
    }
    $has_student_scope = trim((string) ($parent['student_id'] ?? '')) !== '';
$full_name = trim($parent['name']) ?: 'Parent';
$must_change = (int) $parent['must_change_password'] === 1;
$password_reset_pending = (int) ($parent['password_reset_pending'] ?? 0) === 1;
?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Parent Dashboard | NKUM A.W.M.A 'B' Basic School</title>
    <link rel="icon" type="image/png" href="<?= e(gss_url('assets/images/favicon.png')) ?>">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="../assets/css/premium.css" rel="stylesheet">
    <link href="assets/css/parent.css?v=4" rel="stylesheet">
</head>
<body>
<main class="parent-shell px-3 px-md-4">
    <header class="parent-header d-flex justify-content-between align-items-center mb-4">
        <div class="parent-header-brand"><div class="text-uppercase small fw-bold text-secondary">NKUM A.W.M.A 'B' Basic School</div><h1 class="h3 mb-0">Parent Portal</h1></div>
        <div class="parent-header-actions"><span class="d-none d-md-inline text-secondary">Welcome, <?= parent_escape($full_name) ?></span><form class="parent-logout-form" action="../logout.php" method="post"><input type="hidden" name="csrf_token" value="<?= parent_escape(logout_csrf_token()) ?>"><button class="btn btn-outline-secondary btn-sm parent-logout-button" type="submit" aria-label="Log out" title="Log out"><i class="bi bi-box-arrow-right" aria-hidden="true"></i><span>Log out</span></button></form></div>
    </header>

    <?php if ($must_change): ?>
    <section class="parent-card profile-panel p-4 p-md-5 mb-4">
        <div class="mb-4"><h2 class="h4 mb-1"><?= $password_reset_pending ? 'Set a new password' : 'Complete your profile' ?></h2><p class="text-secondary mb-0"><?= $password_reset_pending ? 'Your account password was reset. Sign in with your student ID temporary password and choose a new password to continue.' : 'You signed in with the student\'s ID. Update your details and create a new password before using the dashboard.' ?></p><p class="text-secondary small mt-2 mb-0">Profile pictures are managed by the Headmaster under Parent Info.</p></div>
        <?php if ($profile_error): ?><div class="alert alert-danger" role="alert"><?= parent_escape($profile_error) ?></div><?php endif; ?>
        <form method="post">
            <input type="hidden" name="csrf_token" value="<?= parent_escape($_SESSION['parent_csrf']) ?>">
            <div class="row g-3">
                <div class="col-md-6"><label class="form-label" for="parentName">Name</label><input class="form-control" id="parentName" name="name" value="<?= parent_escape($parent['name']) ?>" required></div>
                <div class="col-md-6"><label class="form-label" for="parentStudentId">Student ID</label><input class="form-control" id="parentStudentId" value="<?= parent_escape($parent['student_id'] ?? '') ?>" readonly></div>
                <div class="col-md-6"><label class="form-label" for="parentEmail">Email</label><input class="form-control" type="email" id="parentEmail" name="email" value="<?= parent_escape($parent['email']) ?>"></div>
                <div class="col-md-6"><label class="form-label" for="parentContact">Contact</label><input class="form-control" id="parentContact" name="contact" value="<?= parent_escape($parent['contact']) ?>" required></div>
                <div class="col-md-6"><label class="form-label" for="parentLocation">Location</label><input class="form-control" id="parentLocation" name="location" value="<?= parent_escape($parent['location']) ?>" required></div>
                <div class="col-md-6"><label class="form-label" for="parentOccupation">Occupation</label><input class="form-control" id="parentOccupation" name="occupation" value="<?= parent_escape($parent['occupation']) ?>" required></div>
                <div class="col-md-6"><label class="form-label" for="newPassword">New password</label><input class="form-control" type="password" id="newPassword" name="new_password" minlength="8" required autocomplete="new-password"></div>
                <div class="col-md-6"><label class="form-label" for="confirmPassword">Confirm password</label><input class="form-control" type="password" id="confirmPassword" name="confirm_password" minlength="8" required autocomplete="new-password"></div>
            </div>
            <button class="btn btn-primary mt-4" type="submit"><i class="bi bi-save"></i> Save and open dashboard</button>
        </form>
    </section>
    <?php else: ?>
    <section class="parent-card p-4 p-md-5">
        <div class="mb-4"><div class="text-uppercase small fw-bold text-secondary"><?= $has_student_scope ? 'Student portals' : 'Family access' ?></div><h2 class="h3 mb-1">Welcome, <?= parent_escape($full_name) ?></h2><p class="text-secondary mb-0"><?= $has_student_scope ? 'Select a student whose portal setup is complete. Students who have not completed setup are hidden.' : 'Select a child to open their portal.' ?></p></div>
        <?php if (!$children): ?>
            <p class="text-secondary mb-0">No children are linked to your account.</p>
        <?php else: ?>
            <div class="row g-3">
                <?php foreach ($children as $child): ?>
                    <div class="col-md-6 col-xl-4">
                        <a class="child-card border rounded-3 p-3 d-flex align-items-center gap-3" href="children/child.php?student_id=<?= (int) $child['id'] ?>">
                            <?php if (!empty($child['profile_image'])): ?><img class="child-photo" src="<?= parent_escape(gss_url(ltrim($child['profile_image'], '/\\'))) ?>" alt="Child photo"><?php else: ?><span class="child-photo d-flex align-items-center justify-content-center fs-4"><i class="bi bi-person"></i></span><?php endif; ?>
                            <span><strong class="d-block"><?= parent_escape(trim($child['first_name'] . ' ' . $child['middle_name'] . ' ' . $child['last_name'])) ?></strong><span class="small text-secondary d-block">Student ID: <?= parent_escape($child['admission_number']) ?></span><span class="small text-secondary"><?= parent_escape($child['class_name'] ?: 'Class not assigned') ?> �� <?= parent_escape(ucfirst($child['status'])) ?></span></span>
                            <i class="bi bi-chevron-right ms-auto"></i>
                        </a>
                    </div>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>
    </section>
    <?php endif; ?>
</main>
</body>
</html>
