<?php
/**
 * NKUM A.W.M.A 'B' Basic School — Logout Handler
 */
session_start();

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: index.php', true, 303);
    exit;
}

$expected_token = $_SESSION['logout_csrf_token'] ?? '';
$submitted_token = $_POST['csrf_token'] ?? '';
if (!is_string($expected_token) || $expected_token === ''
    || !is_string($submitted_token) || !hash_equals($expected_token, $submitted_token)) {
    http_response_code(403);
    exit('Your logout request could not be verified. Refresh the page and try again.');
}

$actor_name = (string) ($_SESSION['user_name'] ?? $_SESSION['parent_name'] ?? 'Unknown account');
$actor_type = isset($_SESSION['parent_id']) ? 'parent' : (string) ($_SESSION['user_role'] ?? 'staff');
$actor_id = (int) ($_SESSION['user_id'] ?? $_SESSION['parent_id'] ?? 0);

require_once __DIR__ . '/db/db_connect.php';
require_once __DIR__ . '/staff/includes/activity_log.php';

try {
    school_activity_log_record(
        $pdo,
        'logout',
        $actor_type === 'parent'
            ? 'Parent logged out: ' . $actor_name
            : ucwords(str_replace('_', ' ', $actor_type)) . ' logged out: ' . $actor_name,
        'Successful account logout',
        $actor_type,
        $actor_id > 0 ? $actor_id : null
    );
} catch (Throwable $activity_error) {
    error_log('Logout activity could not be recorded: ' . $activity_error->getMessage());
}

$_SESSION = [];
session_destroy();

header('Location: index.php', true, 303);
exit;