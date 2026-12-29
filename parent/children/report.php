<?php
session_start();
require_once __DIR__ . '/../../db/db_connect.php';
require_once __DIR__ . '/../../includes/parent_portal.php';

if (empty($_SESSION['parent_id'])) {
    header('Location: ../../index.php#parentLoginModal');
    exit;
}

function parent_report_escape($value): string
{
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}

$student_id = filter_input(INPUT_GET, 'student_id', FILTER_VALIDATE_INT) ?: 0;
$parent_stmt = $pdo->prepare('SELECT email, contact, student_id, role, must_change_password FROM parents WHERE id = ? LIMIT 1');
$parent_stmt->execute([(int) $_SESSION['parent_id']]);
$parent = $parent_stmt->fetch();
$child = null;
$reports = [];

if ($parent && $student_id > 0 && in_array($student_id, parent_portal_accessible_student_ids($pdo, $parent), true)) {
    $child_stmt = $pdo->prepare("SELECT s.id, s.first_name, s.middle_name, s.last_name, s.admission_number, s.profile_image, c.class_name
        FROM students s LEFT JOIN classes c ON c.id = s.class_id
        WHERE s.id = ? AND s.status = 'active' LIMIT 1");
    $child_stmt->execute([$student_id]);
    $child = $child_stmt->fetch();
    if ($child) {
        try {
            $reports_stmt = $pdo->prepare('SELECT id, title, report_html, created_at FROM parent_report_cards WHERE student_id = ? ORDER BY created_at DESC');
            $reports_stmt->execute([(int) $child['id']]);
            $reports = $reports_stmt->fetchAll(PDO::FETCH_ASSOC);
        } catch (Throwable $e) {
            $reports = [];
        }
    }
}

$child_name = $child ? trim($child['first_name'] . ' ' . $child['middle_name'] . ' ' . $child['last_name']) : 'Report cards';
$photo = $child && !empty($child['profile_image']) ? '../../' . ltrim($child['profile_image'], '/\\') : '';
?><!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Report Cards | <?= parent_report_escape($child_name) ?></title>
    <link rel="icon" type="image/png" href="<?= parent_report_escape(gss_url('assets/images/favicon.png')) ?>">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="../../assets/css/premium.css" rel="stylesheet">
    <link href="../assets/css/parent.css" rel="stylesheet">
    <style>
        .report-card-content .student-details-summary { align-items: center; display: flex; gap: 14px; }
        .report-card-content .student-details-summary > table { flex: 1; min-width: 0 !important; }
        .report-card-content .student-position-detail { flex: 0 0 auto; margin: 0; text-align: right; }
        .report-card-content .student-position-detail > span { background: #f5f0e8; border: 1px solid #d5cabc; border-radius: 999px; color: #3b2418; display: inline-block; font-size: .78rem; font-weight: 800; padding: 6px 10px; white-space: nowrap; }
        .report-card-content .student-position-detail > .student-promotion-summary { background: transparent; border: 0; border-radius: 0; color: #3b2418; display: block; font-size: .78rem; font-weight: 800; margin: 0 0 4px; padding: 0; }
        @media screen and (max-width: 620px) {
            .report-card-content .student-details-summary { display: block; }
            .report-card-content .student-details-summary > table { display: block; width: 100% !important; }
            .report-card-content .student-position-detail { display: inline-block; margin-top: 8px; text-align: left; }
        }
        .report-card-list { display: grid; gap: 1rem; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); }
        .report-list-item { min-width: 0; padding: 1rem !important; }
        .report-preview-trigger { background: #faf8f4; border: 1px solid #e6ded2; border-radius: 10px; color: #3b2418; cursor: pointer; display: block; font: inherit; overflow: hidden; padding: .65rem; text-align: left; width: 100%; }
        .report-preview-trigger:hover, .report-preview-trigger:focus-visible { border-color: #c49a50; box-shadow: 0 0 0 3px rgba(196,154,80,.18); outline: none; }
        .report-preview-frame { background: #fff; border: 1px solid #eee8df; border-radius: 6px; display: block; height: 220px; overflow: hidden; position: relative; width: 100%; }
        .report-preview-content { display: block; height: 100%; position: relative; width: 100%; }
        .report-preview-content > .report-card { left: 0; max-width: none !important; position: absolute; top: 0; transform-origin: top left; width: 1000px !important; }
        .report-preview-label { color: #3b2418; display: block; font-size: .82rem; font-weight: 800; margin-top: .6rem; text-align: center; }
        .report-view-modal { border: 0; border-radius: 14px; box-shadow: 0 20px 60px rgba(0,0,0,.28); max-height: 92vh; max-width: none; padding: 0; width: min(1100px, 96vw); }
        .report-view-modal::backdrop { background: rgba(42,25,17,.76); }
        .report-view-modal-header { align-items: center; background: #faf8f4; border-bottom: 1px solid #e6ded2; display: flex; justify-content: space-between; padding: .8rem 1rem; }
        .report-view-modal-header h2 { color: #3b2418; font: 700 1rem Georgia,serif; margin: 0; }
        .report-view-modal-close { align-items: center; background: #f5f0e8; border: 0; border-radius: 7px; color: #3b2418; cursor: pointer; display: inline-flex; height: 40px; justify-content: center; width: 40px; }
        .report-view-modal-content { max-height: calc(92vh - 60px); overflow: auto; padding: 1rem; }
        @media (max-width: 620px) {
            .report-view-modal { border-radius: 10px; max-height: 96vh; width: 96vw; }
            .report-view-modal-content { max-height: calc(96vh - 58px); padding: .6rem; }
            .report-preview-frame { height: 190px; }
        }
    </style>
</head>
<body>
<main class="parent-shell px-3 px-md-4">
    <header class="d-flex justify-content-between align-items-center mb-4">
        <div><div class="text-uppercase small fw-bold text-secondary">NKUM A.W.M.A 'B' Basic School</div><h1 class="h3 mb-0">Report Cards</h1></div>
        <a class="btn btn-outline-secondary btn-sm" href="child.php?student_id=<?= (int) $student_id ?>"><i class="bi bi-arrow-left"></i> Back to child</a>
    </header>
    <?php if (!$child): ?>
        <section class="parent-card p-4"><h2 class="h5">Report cards unavailable</h2><p class="text-secondary mb-0">This child is not linked to your account.</p></section>
    <?php else: ?>
        <section class="parent-card p-4 p-md-5 mb-4">
            <div class="d-flex align-items-center gap-3"><div><?php if ($photo): ?><img class="avatar" src="<?= parent_report_escape($photo) ?>" alt="Child photo"><?php else: ?><span class="avatar d-flex align-items-center justify-content-center fs-2"><i class="bi bi-person"></i></span><?php endif; ?></div><div><div class="text-uppercase small fw-bold text-secondary">Student report cards</div><h2 class="h3 mb-1"><?= parent_report_escape($child_name) ?></h2><p class="text-secondary mb-0"><?= parent_report_escape($child['admission_number']) ?> · <?= parent_report_escape($child['class_name'] ?: 'Class not assigned') ?></p></div></div>
        </section>
        <?php if (!$reports): ?>
            <section class="parent-card p-4"><p class="text-secondary mb-0">No report cards have been sent to this parent account yet.</p></section>
        <?php else: ?>
            <div class="report-card-list">
                <?php foreach ($reports as $report): ?>
                    <article class="parent-card report-list-item">
                        <div class="mb-3">
                            <h2 class="h5 mb-1"><?= parent_report_escape($report['title']) ?></h2>
                            <small class="text-secondary">Sent <?= parent_report_escape(date('d M Y, h:i A', strtotime($report['created_at']))) ?></small>
                        </div>
                        <button class="report-preview-trigger" type="button" aria-haspopup="dialog">
                            <div class="report-preview-frame"><div class="report-preview-content" aria-hidden="true"></div></div>
                            <span class="report-preview-label">Click to view report</span>
                        </button>
                        <template class="report-card-template"><?= $report['report_html'] ?></template>
                    </article>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>
    <?php endif; ?>
</main>
<dialog class="report-view-modal" id="reportViewModal" aria-labelledby="reportViewModalTitle">
    <div class="report-view-modal-header">
        <h2 id="reportViewModalTitle">Student report</h2>
        <button class="report-view-modal-close" type="button" aria-label="Close report"><i class="bi bi-x-lg"></i></button>
    </div>
    <div class="report-view-modal-content" id="reportViewModalContent"></div>
</dialog>
<script>
const reportModal = document.getElementById('reportViewModal');
const reportModalTitle = document.getElementById('reportViewModalTitle');
const reportModalContent = document.getElementById('reportViewModalContent');

document.querySelectorAll('.report-list-item').forEach((entry) => {
    const trigger = entry.querySelector('.report-preview-trigger');
    const template = entry.querySelector('.report-card-template');
    const preview = entry.querySelector('.report-preview-content');
    const title = entry.querySelector('h2');
    if (!trigger || !template || !preview) {
        throw new Error('A parent report preview is missing required content.');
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
        reportModalTitle.textContent = title ? title.textContent.trim() : 'Student report';
        const content = document.createElement('div');
        content.className = 'report-card-content';
        content.append(template.content.cloneNode(true));
        reportModalContent.replaceChildren(content);
        reportModal.showModal();
    });
});

document.querySelector('.report-view-modal-close').addEventListener('click', () => reportModal.close());
reportModal.addEventListener('click', (event) => {
    if (event.target === reportModal) {
        const bounds = reportModal.getBoundingClientRect();
        if (event.clientX < bounds.left || event.clientX > bounds.right || event.clientY < bounds.top || event.clientY > bounds.bottom) {
            reportModal.close();
        }
    }
});
</script>
</body>
</html>
