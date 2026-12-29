<?php
/**
 * Unified school sign-in handler
 */
session_start();

require_once __DIR__ . '/db/db_connect.php';
require_once __DIR__ . '/staff/includes/activity_log.php';

// Default redirect location
$redirect_to = $_SERVER['HTTP_REFERER'] ?? 'index.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: ' . $redirect_to);
    exit;
}

$email = trim((string) ($_POST['identifier'] ?? $_POST['email'] ?? $_POST['username'] ?? ''));
$password = trim($_POST['password'] ?? '');
$account_type = trim((string) ($_POST['account_type'] ?? ''));

if (empty($email) || empty($password)) {
    $_SESSION['login_error'] = 'Please enter your login identifier and password.';
    header('Location: index.php?view=login');
    exit;
}

try {
    $stmt = $pdo->prepare("SELECT id, full_name, password, role, status FROM users WHERE email = ?");
    $stmt->execute([$email]);
    $user = $stmt->fetch();

    // Verify staff by registered email.
    if ($user && $user['status'] === 'active' && password_verify($password, $user['password'])) {
        // Login successful
        session_regenerate_id(true); // Prevent session fixation
        $_SESSION['user_id'] = $user['id'];
        $_SESSION['user_name'] = $user['full_name'];
        $_SESSION['user_role'] = $user['role'];
        $role_label = ucwords(str_replace('_', ' ', (string) $user['role']));
        try {
            school_activity_log_record(
                $pdo,
                'login',
                $role_label . ' logged in: ' . (string) $user['full_name'],
                'Successful account login',
                (string) $user['role'],
                (int) $user['id']
            );
        } catch (PDOException $activity_error) {
            error_log('Staff login activity could not be recorded: ' . $activity_error->getMessage());
        }

        // Keep each staff role inside its own workspace.
        $redirect_url = match ($user['role']) {
            'teacher' => gss_url('staff/teacher/dashboard/dashboard.php'),
            'academic' => gss_url('staff/academics/dashboard.php'),
            'admin' => gss_url('staff/admin/admin.php'),
            'accountant' => gss_url('staff/admin/accountant/dashoard/dashboard.php'),
            'store_keeper' => gss_url('staff/store/dashboard/dashboard.php'),
            'media' => gss_url('staff/media/media.php'),
            'headmaster', 'super_admin' => gss_url('staff/superadmin/dashboard/dashboard.php'),
            default => gss_url('staff/superadmin/dashboard/dashboard.php'),
        };
        header('Location: ' . $redirect_url);
        exit;
    }
    if ($account_type === 'staff') {
        $_SESSION['staff_login_error'] = $user
            && ($user['role'] ?? '') === 'teacher'
            && ($user['status'] ?? '') !== 'active'
            && password_verify($password, $user['password'])
                ? 'This teacher account is inactive. Contact the school administrator to restore access.'
                : 'Invalid staff email or password.';
        header('Location: ' . $redirect_to . '#staffLoginModal');
        exit;
    }
    // Parent login form: try the parent login flow.
    $_POST['identifier'] = $email;
    require __DIR__ . '/login_parent.php';
} catch (PDOException $e) {
    error_log("Staff login error: " . $e->getMessage());
    $_SESSION['login_error'] = 'An error occurred. Please try again later.';
    header('Location: index.php?view=login');
    exit;
}