<?php
// Backwards-compatible URL for bookmarks and old login sessions.
header('Location: parent/dashboard.php');
exit;

function parent_escape($value): string
{
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}

$pdo->exec("CREATE TABLE IF NOT EXISTS parents (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    email VARCHAR(190) NULL UNIQUE,
    contact VARCHAR(50) NULL,
    location VARCHAR(150) NULL,
    occupation VARCHAR(150) NULL,
    profile_image VARCHAR(255) NULL,
    password VARCHAR(255) NOT NULL,
    must_change_password TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");

$parent_id = (int) $_SESSION['parent_id'];
$message = '';
$message_type = 'danger';

if (empty($_SESSION['parent_csrf'])) {
    $_SESSION['parent_csrf'] = bin2hex(random_bytes(32));
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    try {
        if (!hash_equals($_SESSION['parent_csrf'], $_POST['csrf_token'] ?? '')) {
            throw new RuntimeException('Your session has expired. Please try again.');
        }

        $name = trim($_POST['name'] ?? '');
        $contact = trim($_POST['contact'] ?? '');
        $location = trim($_POST['location'] ?? '');
        $occupation = trim($_POST['occupation'] ?? '');
        $new_password = (string) ($_POST['new_password'] ?? '');
        $confirm_password = (string) ($_POST['confirm_password'] ?? '');
        $current_stmt = $pdo->prepare('SELECT * FROM parents WHERE id = ? LIMIT 1');
        $current_stmt->execute([$parent_id]);
        $current = $current_stmt->fetch();
        if (!$current) {
            throw new RuntimeException('Parent account not found.');
        }

        $must_change = (int) $current['must_change_password'] === 1;
        if ($name === '' || $contact === '' || $location === '' || $occupation === '') {
            throw new RuntimeException('Please complete all profile details.');
        }
        if ($must_change && $new_password === '') {
            throw new RuntimeException('Please create a new password before continuing.');
        }
        if ($new_password !== '' && (strlen($new_password) < 8 || $new_password !== $confirm_password)) {
            throw new RuntimeException('New password and confirmation must match and be at least 8 characters.');
        }

        $profile_image = $current['profile_image'];
        if (isset($_FILES['profile_image']) && $_FILES['profile_image']['error'] !== UPLOAD_ERR_NO_FILE) {
            if ($_FILES['profile_image']['error'] !== UPLOAD_ERR_OK || $_FILES['profile_image']['size'] > 5 * 1024 * 1024) {
                throw new RuntimeException('Profile picture must be an image no larger than 5 MB.');
            }
            $allowed_images = ['image/jpeg' => 'jpg', 'image/png' => 'png', 'image/webp' => 'webp'];
            $mime = (new finfo(FILEINFO_MIME_TYPE))->file($_FILES['profile_image']['tmp_name']);
            if (!isset($allowed_images[$mime])) {
                throw new RuntimeException('Use a JPG, PNG, or WebP profile picture.');
            }
            $directory = __DIR__ . '/uploads/profile';
            if (!is_dir($directory) && !mkdir($directory, 0755, true)) {
                throw new RuntimeException('Could not prepare the profile picture folder.');
            }
            $profile_image = 'uploads/profile/' . bin2hex(random_bytes(16)) . '.' . $allowed_images[$mime];
            if (!move_uploaded_file($_FILES['profile_image']['tmp_name'], __DIR__ . '/' . $profile_image)) {
                throw new RuntimeException('Could not save the profile picture.');
            }
        }

        $fields = 'name = ?, contact = ?, location = ?, occupation = ?, profile_image = ?, must_change_password = 0';
        $params = [$name, $contact, $location, $occupation, $profile_image];
        if ($new_password !== '') {
            $fields .= ', password = ?';
            $params[] = password_hash($new_password, PASSWORD_DEFAULT);
        }
        $params[] = $parent_id;
        $pdo->prepare("UPDATE parents SET {$fields}, updated_at = NOW() WHERE id = ?")->execute($params);
        $_SESSION['parent_name'] = $name;
        $_SESSION['parent_must_change_password'] = 0;
        $message = 'Profile saved successfully.';
        $message_type = 'success';
    } catch (Throwable $e) {
        $message = $e->getMessage();
    }
}

$stmt = $pdo->prepare('SELECT name, email, contact, location, occupation, profile_image, must_change_password FROM parents WHERE id = ? LIMIT 1');
$stmt->execute([$parent_id]);
$parent = $stmt->fetch();
if (!$parent) {
    $_SESSION = [];
    header('Location: index.php#parentLoginModal');
    exit;
}
$must_change = (int) $parent['must_change_password'] === 1;
?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Parent Dashboard | NKUM A.W.M.A 'B' Basic School</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: #f3f6f8; color: #173042; }
        .parent-shell { max-width: 760px; margin: 5rem auto; }
        .profile-panel { background: #fff; border-top: 5px solid #e29b35; box-shadow: 0 10px 35px rgba(23,48,66,.1); }
        .profile-avatar { width: 92px; height: 92px; object-fit: cover; border-radius: 50%; background: #dbe9ee; }
    </style>
</head>
<body>
<main class="parent-shell px-3">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <div><div class="text-uppercase small fw-bold text-secondary">NKUM A.W.M.A 'B' Basic School</div><h1 class="h3 mb-0">Parent Dashboard</h1></div>
        <a class="btn btn-outline-secondary btn-sm" href="logout.php">Log out</a>
    </div>
    <section class="profile-panel rounded-3 p-4 p-md-5">
        <div class="d-flex align-items-center gap-3 mb-4">
            <?php if (!empty($parent['profile_image'])): ?><img class="profile-avatar" src="<?= parent_escape($parent['profile_image']) ?>" alt="Profile picture"><?php else: ?><div class="profile-avatar d-flex align-items-center justify-content-center fs-2">&#128100;</div><?php endif; ?>
            <div><h2 class="h4 mb-1"><?= $must_change ? 'Complete your profile' : 'Your profile' ?></h2><p class="text-secondary mb-0"><?= $must_change ? 'Use the temporary password only for this first entry, then save a new password.' : 'Keep your parent details up to date.' ?></p></div>
        </div>
        <?php if ($message): ?><div class="alert alert-<?= parent_escape($message_type) ?>" role="alert"><?= parent_escape($message) ?></div><?php endif; ?>
        <form method="post" enctype="multipart/form-data">
            <input type="hidden" name="csrf_token" value="<?= parent_escape($_SESSION['parent_csrf']) ?>">
            <div class="row g-3">
                <div class="col-md-6"><label class="form-label" for="parentName">Name</label><input class="form-control" id="parentName" name="name" value="<?= parent_escape($parent['name']) ?>" required></div>
                <div class="col-md-6"><label class="form-label" for="parentEmail">Email</label><input class="form-control" id="parentEmail" value="<?= parent_escape($parent['email']) ?>" readonly></div>
                <div class="col-md-6"><label class="form-label" for="parentContact">Contact</label><input class="form-control" id="parentContact" name="contact" value="<?= parent_escape($parent['contact']) ?>" required></div>
                <div class="col-md-6"><label class="form-label" for="parentLocation">Location</label><input class="form-control" id="parentLocation" name="location" value="<?= parent_escape($parent['location']) ?>" required></div>
                <div class="col-md-6"><label class="form-label" for="parentOccupation">Occupation</label><input class="form-control" id="parentOccupation" name="occupation" value="<?= parent_escape($parent['occupation']) ?>" required></div>
                <div class="col-md-6"><label class="form-label" for="parentPicture">Profile picture</label><input class="form-control" type="file" id="parentPicture" name="profile_image" accept="image/jpeg,image/png,image/webp"></div>
                <div class="col-md-6"><label class="form-label" for="newPassword">New password<?= $must_change ? '' : ' (optional)' ?></label><input class="form-control" type="password" id="newPassword" name="new_password" minlength="8" <?= $must_change ? 'required' : '' ?> autocomplete="new-password"></div>
                <div class="col-md-6"><label class="form-label" for="confirmPassword">Confirm password<?= $must_change ? '' : ' (optional)' ?></label><input class="form-control" type="password" id="confirmPassword" name="confirm_password" minlength="8" <?= $must_change ? 'required' : '' ?> autocomplete="new-password"></div>
            </div>
            <button class="btn btn-primary mt-4" type="submit">Save profile</button>
        </form>
    </section>
</main>
</body>
</html>
