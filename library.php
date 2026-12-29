<?php
session_start();
require_once __DIR__ . '/vendor/autoload.php';
require_once __DIR__ . '/db/db_connect.php';
require_once __DIR__ . '/staff/includes/auth_functions.php';
require_once __DIR__ . '/includes/parent_portal.php';
require_once __DIR__ . '/includes/library_documents.php';

library_ensure_table($pdo);
if (empty($_SESSION['public_library_csrf'])) {
    $_SESSION['public_library_csrf'] = bin2hex(random_bytes(32));
}
$csrf_token = $_SESSION['public_library_csrf'];
$parent_nav_available = false;
$parent_download_available = false;
$parent_accessible_student_ids = [];
$parent_nav_student_id = 0;
$parent_portal_url = gss_url('parent/dashboard.php');
$staff_download_available = false;
if (is_logged_in() && is_authorized(['teacher', 'headmaster', 'super_admin'])) {
    $staff_user_id = filter_var($_SESSION['user_id'] ?? null, FILTER_VALIDATE_INT);
    if ($staff_user_id) {
        $staff_stmt = $pdo->prepare("SELECT role FROM users WHERE id = ? AND status = 'active' LIMIT 1");
        $staff_stmt->execute([$staff_user_id]);
        $staff_role = $staff_stmt->fetchColumn();
        $staff_download_available = is_string($staff_role)
            && in_array($staff_role, ['teacher', 'headmaster', 'super_admin'], true)
            && has_role($staff_role);
    }
}
if (!empty($_SESSION['parent_id'])) {
    $parent_stmt = $pdo->prepare('SELECT id, email, contact, student_id, role, must_change_password FROM parents WHERE id = ? LIMIT 1');
    $parent_stmt->execute([(int) $_SESSION['parent_id']]);
    $parent_account = $parent_stmt->fetch(PDO::FETCH_ASSOC);
    if ($parent_account) {
        $parent_nav_available = true;
        $parent_accessible_student_ids = parent_portal_accessible_student_ids($pdo, $parent_account);
        $parent_download_available = $parent_accessible_student_ids !== [];
        $return_student_id = filter_var(
            $_POST['return_student_id'] ?? $_GET['student_id'] ?? null,
            FILTER_VALIDATE_INT
        );
        if ($return_student_id && in_array(
            (int) $return_student_id,
            $parent_accessible_student_ids,
            true
        )) {
            $parent_nav_student_id = (int) $return_student_id;
            $parent_portal_url = gss_url('parent/children/child.php?student_id=' . $parent_nav_student_id);
        }
    }
}
$parent_download_context = $parent_download_available && $parent_nav_student_id > 0;

if (isset($_GET['read'])) {
    $document_id = filter_var($_GET['read'], FILTER_VALIDATE_INT);
    $document_stmt = $pdo->prepare("SELECT * FROM library_documents WHERE id = ? AND status = 'approved' LIMIT 1");
    $document_stmt->execute([$document_id ?: 0]);
    $document = $document_stmt->fetch(PDO::FETCH_ASSOC);
    if (!$document) {
        http_response_code(404);
        exit;
    }
    if ((string) $document['file_mime'] === 'application/vnd.openxmlformats-officedocument.wordprocessingml.document') {
        try {
            $preview_html = library_docx_preview_html($document);
        } catch (RuntimeException $error) {
            error_log('Library DOCX preview failed: ' . $error->getMessage());
            http_response_code(500);
            header('Content-Type: text/html; charset=UTF-8');
            echo '<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Preview unavailable</title><body><p>This document could not be previewed. Please try again later.</p></body></html>';
            exit;
        }
        header('Content-Type: text/html; charset=UTF-8');
        header('X-Content-Type-Options: nosniff');
        header('Cache-Control: private, no-store, max-age=0');
        echo $preview_html;
        exit;
    }
    if (!((string) $document['file_mime'] === 'application/pdf' || str_starts_with((string) $document['file_mime'], 'image/'))) {
        http_response_code(415);
        exit;
    }
    library_stream_document($document, true);
}

if ($_SERVER['REQUEST_METHOD'] === 'POST' && (string) ($_POST['action'] ?? '') === 'download_session') {
    $document_id = filter_var($_POST['document_id'] ?? null, FILTER_VALIDATE_INT);
    if (!$document_id || !hash_equals($csrf_token, (string) ($_POST['csrf_token'] ?? ''))) {
        http_response_code(403);
        exit;
    }
    $document_stmt = $pdo->prepare("SELECT * FROM library_documents WHERE id = ? AND status = 'approved' LIMIT 1");
    $document_stmt->execute([$document_id]);
    $document = $document_stmt->fetch(PDO::FETCH_ASSOC);
    if (!$document) {
        http_response_code(404);
        exit;
    }

    if (!$parent_download_context && !$staff_download_available) {
        http_response_code(403);
        exit;
    }

    session_write_close();
    library_stream_document($document, false);
}

$documents = $pdo->query("SELECT id, title, description, original_name, file_path, file_mime, created_by_role, created_at
    FROM library_documents
    WHERE status = 'approved'
    ORDER BY created_at DESC LIMIT 100")->fetchAll(PDO::FETCH_ASSOC);
?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="Read and download learning documents and pictures shared by NKUM A.W.M.A 'B' Basic School.">
    <title>School Library | NKUM A.W.M.A 'B' Basic School</title>
    <link rel="icon" type="image/png" href="<?= htmlspecialchars(gss_url('assets/images/favicon.png'), ENT_QUOTES, 'UTF-8') ?>">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="<?= htmlspecialchars(gss_url('assets/css/library.css?v=11'), ENT_QUOTES, 'UTF-8') ?>">
</head>
<body class="library-public">
    <a class="library-skip-link" href="#library-main">Skip to Library</a>
    <header class="library-public-header">
        <div class="library-public-nav">
            <div class="library-public-brand">
                <img src="<?= htmlspecialchars(gss_url('assets/images/favicon.png'), ENT_QUOTES, 'UTF-8') ?>" alt="">
                <span>NKUM A.W.M.A 'B'<small>Basic School</small></span>
            </div>
            <?php if ($parent_nav_available): ?>
                <div class="library-parent-actions">
                    <a class="library-parent-link" href="<?= htmlspecialchars($parent_portal_url, ENT_QUOTES, 'UTF-8') ?>"><i class="bi bi-person-circle" aria-hidden="true"></i><span>Child Portal</span></a>
                    <form action="<?= htmlspecialchars(gss_url('logout.php'), ENT_QUOTES, 'UTF-8') ?>" method="post">
                        <input type="hidden" name="csrf_token" value="<?= library_escape(logout_csrf_token()) ?>">
                        <button class="library-parent-logout" type="submit" aria-label="Log out" title="Log out"><i class="bi bi-box-arrow-right" aria-hidden="true"></i><span>Log out</span></button>
                    </form>
                </div>
            <?php else: ?>
                <div class="library-parent-actions">
                    <a class="library-parent-link" href="<?= htmlspecialchars(gss_url('index.php?view=login'), ENT_QUOTES, 'UTF-8') ?>"><i class="bi bi-box-arrow-in-right" aria-hidden="true"></i><span>Sign in</span></a>
                </div>
            <?php endif; ?>
        </div>
    </header>
    <main id="library-main" class="library-public-main">
        <section class="library-public-intro">
            <span class="library-eyebrow"><i class="bi bi-book-half"></i> Learning resources</span>
            <h1>School Library</h1>
        </section>
        <?php if (!$documents): ?>
            <section class="library-public-empty"><i class="bi bi-journals"></i><h2>The Library is getting ready</h2><p>Approved learning resources will appear here.</p></section>
        <?php else: ?>
            <section class="library-public-grid" aria-label="Published Library posts">
                <?php foreach ($documents as $document): ?>
                    <?php
                    $document_id = (int) $document['id'];
                    $mime = (string) $document['file_mime'];
                    $is_image = str_starts_with($mime, 'image/');
                    $is_pdf = $mime === 'application/pdf';
                    $is_docx = $mime === 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
                    $kind = $is_image ? 'Picture' : ($is_pdf ? 'PDF document' : 'Word document');
                    $document_excerpt = '';
                    if ($is_docx) {
                        try {
                            $document_excerpt = library_docx_excerpt($document);
                        } catch (RuntimeException $error) {
                            error_log('Library DOCX card preview failed: ' . $error->getMessage());
                            $document_excerpt = 'Document preview is unavailable.';
                        }
                    } elseif ($is_pdf) {
                        try {
                            $document_excerpt = library_pdf_excerpt($document);
                        } catch (RuntimeException $error) {
                            error_log('Library PDF card preview failed: ' . $error->getMessage());
                            $document_excerpt = 'PDF preview is unavailable.';
                        }
                    }
                    ?>
                    <article class="library-public-card">
                        <?php if ($is_image): ?>
                            <a class="library-image-preview" href="library.php?read=<?= $document_id ?>" target="_blank" rel="noopener noreferrer" aria-label="Open picture: <?= library_escape($document['title']) ?>">
                                <img src="library.php?read=<?= $document_id ?>" alt="<?= library_escape($document['title']) ?>" loading="lazy">
                            </a>
                        <?php elseif ($is_pdf || $is_docx): ?>
                            <button class="library-document-art library-document-preview <?= $is_pdf ? 'is-pdf' : 'is-word' ?>" type="button" data-document-id="<?= $document_id ?>" data-document-title="<?= library_escape($document['title']) ?>" aria-label="Open document preview: <?= library_escape($document['title']) ?>" aria-haspopup="dialog" aria-controls="libraryReaderDialog">
                                <span class="library-document-excerpt"><?= library_escape($document_excerpt) ?></span>
                            </button>
                        <?php else: ?>
                            <div class="library-document-art <?= $is_pdf ? 'is-pdf' : 'is-word' ?>" aria-hidden="true">
                                <i class="bi <?= $is_pdf ? 'bi-file-earmark-pdf' : 'bi-file-earmark-word' ?>"></i><span><?= library_escape(strtoupper(pathinfo((string) $document['original_name'], PATHINFO_EXTENSION))) ?></span>
                            </div>
                        <?php endif; ?>
                        <div class="library-public-card-copy">
                            <span class="library-file-type"><?= library_escape($kind) ?></span>
                            <h2><?= library_escape($document['title']) ?></h2>
                            <?php if (!empty($document['description'])): ?><p><?= nl2br(library_escape($document['description'])) ?></p><?php endif; ?>
                            <small>Posted <?= library_escape(date('d M Y', strtotime((string) $document['created_at']))) ?></small>
                            <div class="library-public-actions">
                                <?php if (!$is_image && !$is_pdf && !$is_docx): ?><span class="library-preview-note">Older Word files cannot be previewed in the browser.</span><?php endif; ?>
                                <?php if ($parent_download_context || $staff_download_available): ?>
                                    <form class="library-parent-download-form" method="post">
                                        <input type="hidden" name="action" value="download_session">
                                        <input type="hidden" name="csrf_token" value="<?= library_escape($csrf_token) ?>">
                                        <input type="hidden" name="document_id" value="<?= $document_id ?>">
                                        <input type="hidden" name="return_student_id" value="<?= $parent_nav_student_id ?>">
                                        <button class="library-primary-button" type="submit"><i class="bi bi-download" aria-hidden="true"></i> Download</button>
                                    </form>
                                <?php else: ?>
                                    <button class="library-primary-button library-download-locked" type="button" aria-haspopup="dialog" aria-controls="libraryAccessDialog"><i class="bi bi-lock-fill" aria-hidden="true"></i><i class="bi bi-download" aria-hidden="true"></i> Download</button>
                                <?php endif; ?>
                            </div>
                        </div>
                    </article>
                <?php endforeach; ?>
            </section>
        <?php endif; ?>
    </main>
    <footer class="library-public-footer"><span>NKUM A.W.M.A 'B' Basic School</span></footer>

    <dialog class="library-reader-dialog" id="libraryReaderDialog" aria-labelledby="libraryReaderTitle">
        <div class="library-reader-shell">
            <div class="library-reader-header">
                <h2 id="libraryReaderTitle">Document preview</h2>
                <button class="library-dialog-close library-reader-close" type="button" id="libraryReaderClose" aria-label="Close document preview">&times;</button>
            </div>
            <iframe class="library-reader-frame" id="libraryReaderFrame" title="Library document preview" src="about:blank"></iframe>
        </div>
    </dialog>

    <dialog class="library-download-dialog" id="libraryAccessDialog" aria-labelledby="libraryAccessTitle">
        <div class="library-download-form">
            <button class="library-dialog-close" type="button" id="libraryAccessClose" aria-label="Close">&times;</button>
            <span class="library-eyebrow"><i class="bi bi-lock-fill" aria-hidden="true"></i> Access restricted</span>
            <h2 id="libraryAccessTitle">You can't access this download</h2>
            <p>Sign in as a parent and open the Library from your child's portal to download this file. Signed-in school staff can also download it.</p>
            <a class="library-primary-button" href="<?= htmlspecialchars(gss_url('index.php?view=login'), ENT_QUOTES, 'UTF-8') ?>">Sign in</a>
        </div>
    </dialog>
    <script>
        (() => {
            const accessDialog = document.getElementById('libraryAccessDialog');
            const accessCloseButton = document.getElementById('libraryAccessClose');
            const readerDialog = document.getElementById('libraryReaderDialog');
            const readerFrame = document.getElementById('libraryReaderFrame');
            const readerTitle = document.getElementById('libraryReaderTitle');
            const readerCloseButton = document.getElementById('libraryReaderClose');

            document.querySelectorAll('.library-download-locked').forEach((button) => {
                button.addEventListener('click', () => {
                    if (!accessDialog) return;
                    if (typeof accessDialog.showModal === 'function') accessDialog.showModal();
                    else accessDialog.setAttribute('open', '');
                });
            });

            const closeAccessDialog = () => {
                if (!accessDialog) return;
                if (typeof accessDialog.close === 'function') accessDialog.close();
                else accessDialog.removeAttribute('open');
            };
            if (accessCloseButton) accessCloseButton.addEventListener('click', closeAccessDialog);
            if (accessDialog) accessDialog.addEventListener('click', (event) => {
                if (event.target === accessDialog) closeAccessDialog();
            });

            const closeReaderDialog = () => {
                if (!readerDialog || !readerFrame) return;
                if (typeof readerDialog.close === 'function') readerDialog.close();
                else readerDialog.removeAttribute('open');
                readerFrame.src = 'about:blank';
            };
            document.querySelectorAll('.library-document-preview').forEach((button) => {
                button.addEventListener('click', () => {
                    if (!readerDialog || !readerFrame || !readerTitle) return;
                    readerTitle.textContent = button.dataset.documentTitle || 'Document preview';
                    readerFrame.src = 'library.php?read=' + encodeURIComponent(button.dataset.documentId || '');
                    if (typeof readerDialog.showModal === 'function') readerDialog.showModal();
                    else readerDialog.setAttribute('open', '');
                });
            });
            if (readerCloseButton) readerCloseButton.addEventListener('click', closeReaderDialog);
            if (readerDialog) readerDialog.addEventListener('click', (event) => {
                if (event.target === readerDialog) closeReaderDialog();
            });
            if (readerDialog) readerDialog.addEventListener('close', () => {
                if (readerFrame) readerFrame.src = 'about:blank';
            });
        })();
    </script>
</body>
</html>
