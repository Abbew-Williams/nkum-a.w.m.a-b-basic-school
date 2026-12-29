<?php
declare(strict_types=1);

require_once __DIR__ . '/../../db/db_connect.php';

$student_id = filter_input(INPUT_GET, 'student_id', FILTER_VALIDATE_INT) ?: 0;
$escape = static fn ($value): string => htmlspecialchars((string) $value, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');

$student = null;
if ($student_id > 0) {
    $student_stmt = $pdo->prepare("SELECT s.id, s.first_name, s.middle_name, s.last_name,
            s.class_id, s.admission_number, s.admission_date, s.created_at, s.profile_image,
            s.date_of_birth, s.gender, s.status, s.location,
            s.father_name, s.father_email, s.father_contact,
            s.mother_name, s.mother_email, s.mother_contact,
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
    $student_stmt->execute([$student_id]);
    $student = $student_stmt->fetch(PDO::FETCH_ASSOC) ?: null;
}

$headmaster = null;
if ($student) {
    $headmaster_stmt = $pdo->query("SELECT full_name, email, contact FROM users
        WHERE role IN ('headmaster', 'super_admin') AND status = 'active'
        ORDER BY CASE WHEN role = 'headmaster' THEN 0 ELSE 1 END, full_name
        LIMIT 1");
    $headmaster = $headmaster_stmt->fetch(PDO::FETCH_ASSOC) ?: null;
}

$student_name = $student
    ? trim(implode(' ', array_filter([$student['first_name'] ?? '', $student['middle_name'] ?? '', $student['last_name'] ?? ''])))
    : 'Student unavailable';
$admission_date_value = $student ? trim((string) ($student['admission_date'] ?? '')) : '';
if ($admission_date_value === '' && $student) {
    $admission_date_value = trim((string) ($student['created_at'] ?? ''));
}
$admission_timestamp = $admission_date_value !== '' ? strtotime($admission_date_value) : false;
$admission_date = $admission_timestamp !== false ? date('jS F, Y', $admission_timestamp) : 'Not provided';
$birth_date_value = $student ? trim((string) ($student['date_of_birth'] ?? '')) : '';
$birth_timestamp = $birth_date_value !== '' ? strtotime($birth_date_value) : false;
$birth_date = $birth_timestamp !== false ? date('jS F, Y', $birth_timestamp) : 'Not provided';
$age = 'Not provided';
if ($birth_date_value !== '') {
    try {
        $age = (new DateTime($birth_date_value))->diff(new DateTime('today'))->y . ' years';
    } catch (Throwable $error) {
        $age = 'Not provided';
    }
}
$photo = $student && trim((string) ($student['profile_image'] ?? '')) !== ''
    ? gss_url(ltrim((string) $student['profile_image'], '/\\'))
    : '';
?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= $escape($student_name) ?> | Student Card</title>
    <link rel="icon" type="image/png" href="<?= $escape(gss_url('assets/images/favicon.png')) ?>">
    <style>
        :root { color-scheme: light; }
        * { box-sizing: border-box; }
        body { margin: 0; background: #f3eee4; color: #211916; font-family: Arial, sans-serif; }
        .page { min-height: 100vh; display: grid; place-items: center; padding: 18px; }
        .card { width: min(460px, 100%); overflow: hidden; border: 2px solid #71000b; border-radius: 18px; background: #fffaf0; box-shadow: 0 14px 34px rgba(59,36,24,.18); }
        .header { position: relative; min-height: 94px; display: grid; place-items: center; padding: 13px 52px; background: #71000b; color: #fff; text-align: center; }
        .header::after { content: ""; position: absolute; left: 0; right: 0; bottom: -1px; height: 7px; background: #e8b916; border-radius: 50% 50% 0 0; }
        .logo { position: absolute; top: 12px; width: 42px; height: 42px; border: 2px solid #fff; border-radius: 50%; background: #fff; object-fit: contain; }
        .logo-left { left: 12px; }
        .logo-right { right: 12px; }
        .school { font-size: 17px; line-height: 1.15; font-weight: 900; }
        .motto { margin-top: 7px; color: #ffe28c; font-size: 11px; font-weight: 800; letter-spacing: 1px; }
        .body { padding: 18px; }
        .identity { display: flex; align-items: flex-start; gap: 16px; }
        .photo { flex: 0 0 112px; width: 112px; height: 136px; border: 3px solid #71000b; border-radius: 10px; background: #eee3cf; object-fit: cover; object-position: center; }
        .photo-fallback { display: grid; place-items: center; color: #71000b; font-size: 48px; font-weight: 900; }
        .identity-copy { min-width: 0; padding-top: 3px; }
        .name { margin: 0 0 10px; font-family: Georgia, serif; font-size: 24px; line-height: 1.12; overflow-wrap: anywhere; }
        .status { display: inline-block; margin-bottom: 9px; border-radius: 999px; background: #e7f3df; color: #355b27; padding: 5px 9px; font-size: 11px; font-weight: 900; }
        .info-section { margin-top: 20px; }
        .section-title { margin: 0 0 9px; color: #71000b; font-family: Georgia, serif; font-size: 17px; }
        .details { display: grid; grid-template-columns: 1fr; gap: 8px; }
        .detail { border: 1px solid #dcc6a2; border-radius: 9px; background: #fff; padding: 9px 10px; }
        .label { display: block; margin-bottom: 3px; color: #71000b; font-size: 10px; font-weight: 900; letter-spacing: .7px; text-transform: uppercase; }
        .value { display: block; font-size: 15px; font-weight: 800; overflow-wrap: anywhere; }
        .contact-title { margin: 0 0 10px; color: #3b2418; font-size: 14px; font-weight: 900; }
        .contact-detail + .contact-detail { margin-top: 8px; }
        .school-contact { margin-top: 20px; border-top: 1px solid #dfcfae; padding-top: 14px; }
        .school-contact-title { margin: 0 0 9px; color: #71000b; font-size: 13px; font-weight: 900; }
        .school-contact-details { display: grid; gap: 7px; }
        .school-contact-row { display: grid; grid-template-columns: 72px minmax(0, 1fr); align-items: start; gap: 8px; border: 1px solid #e6d8bf; border-radius: 8px; background: #fff; padding: 8px 10px; }
        .school-contact-label { color: #71000b; font-size: 10px; font-weight: 900; text-transform: uppercase; }
        .school-contact-value { min-width: 0; color: #211916; font-size: 12px; font-weight: 700; line-height: 1.4; overflow-wrap: anywhere; }
        .footer { background: #71000b; color: #fff4df; padding: 9px 12px; text-align: center; font-family: Georgia, serif; font-size: 12px; font-style: italic; font-weight: bold; }
        .unavailable { max-width: 390px; border: 1px solid #dbcdb5; border-radius: 14px; background: #fffaf0; padding: 24px; text-align: center; }
        @media (max-width: 380px) { .page { padding: 10px; } .identity { gap: 12px; } .photo { flex-basis: 92px; width: 92px; height: 116px; } .name { font-size: 20px; } }
    </style>
</head>
<body>
<main class="page">
<?php if (!$student): ?>
    <section class="unavailable"><h1>Student unavailable</h1><p>This student card could not be found or the student is no longer active.</p></section>
<?php else: ?>
    <article class="card">
        <header class="header">
            <img class="logo logo-left" src="<?= $escape(gss_url('assets/images/favicon.png')) ?>" alt="">
            <img class="logo logo-right" src="<?= $escape(gss_url('assets/images/favicon.png')) ?>" alt="">
            <div>
                <div class="school">NKUM A.W.M.A 'B' BASIC SCHOOL</div>
                <div class="motto">KNOWLEDGE IS POWER</div>
            </div>
        </header>
        <div class="body">
            <div class="identity">
                <?php if ($photo): ?>
                    <img class="photo" src="<?= $escape($photo) ?>" alt="<?= $escape($student_name) ?>">
                <?php else: ?>
                    <div class="photo photo-fallback" aria-label="No profile photo">N</div>
                <?php endif; ?>
                <div class="identity-copy">
                    <h1 class="name"><?= $escape($student_name) ?></h1>
                    <span class="status">ACTIVE STUDENT</span>
                </div>
            </div>
            <section class="info-section" aria-labelledby="student-details-title">
                <h2 class="section-title" id="student-details-title">Student details</h2>
                <div class="details">
                    <div class="detail"><span class="label">Student ID</span><span class="value"><?= $escape($student['admission_number'] ?: 'Not provided') ?></span></div>
                    <div class="detail"><span class="label">Class</span><span class="value"><?= $escape($student['class_name'] ?: 'Not assigned') ?></span></div>
                    <div class="detail"><span class="label">Date of Admission</span><span class="value"><?= $escape($admission_date) ?></span></div>
                    <div class="detail"><span class="label">Date of Birth</span><span class="value"><?= $escape($birth_date) ?></span></div>
                    <div class="detail"><span class="label">Age</span><span class="value"><?= $escape($age) ?></span></div>
                    <div class="detail"><span class="label">Gender</span><span class="value"><?= $escape($student['gender'] ?: 'Not provided') ?></span></div>
                    <div class="detail"><span class="label">Location</span><span class="value"><?= $escape($student['location'] ?: 'Not provided') ?></span></div>
                    <div class="detail"><span class="label">Status</span><span class="value"><?= $escape(ucfirst((string) $student['status'])) ?></span></div>
                </div>
            </section>
            <section class="info-section" aria-labelledby="guardian-details-title">
                <h2 class="section-title" id="guardian-details-title">Parent and guardian details</h2>
                <div class="details">
                    <article class="detail">
                        <h3 class="contact-title">Father / guardian</h3>
                        <div class="contact-detail"><span class="label">Name</span><span class="value"><?= $escape($student['father_name'] ?: 'Not provided') ?></span></div>
                        <div class="contact-detail"><span class="label">Email</span><span class="value"><?= $escape($student['father_email'] ?: 'Not provided') ?></span></div>
                        <div class="contact-detail"><span class="label">Contact</span><span class="value"><?= $escape($student['father_contact'] ?: 'Not provided') ?></span></div>
                    </article>
                    <article class="detail">
                        <h3 class="contact-title">Mother / guardian</h3>
                        <div class="contact-detail"><span class="label">Name</span><span class="value"><?= $escape($student['mother_name'] ?: 'Not provided') ?></span></div>
                        <div class="contact-detail"><span class="label">Email</span><span class="value"><?= $escape($student['mother_email'] ?: 'Not provided') ?></span></div>
                        <div class="contact-detail"><span class="label">Contact</span><span class="value"><?= $escape($student['mother_contact'] ?: 'Not provided') ?></span></div>
                    </article>
                </div>
            </section>
            <section class="info-section" aria-labelledby="teacher-details-title">
                <h2 class="section-title" id="teacher-details-title">Class teacher details</h2>
                <div class="details">
                    <div class="detail"><span class="label">Name</span><span class="value"><?= $escape($student['teacher_name'] ?: 'Not assigned') ?></span></div>
                    <div class="detail"><span class="label">Email</span><span class="value"><?= $escape($student['teacher_email'] ?: 'Not provided') ?></span></div>
                    <div class="detail"><span class="label">Contact</span><span class="value"><?= $escape($student['teacher_contact'] ?: 'Not provided') ?></span></div>
                </div>
            </section>
            <section class="school-contact" aria-labelledby="school-contact-title">
                <h2 class="school-contact-title" id="school-contact-title">School contact</h2>
                <?php if ($headmaster): ?>
                    <div class="school-contact-details">
                        <div class="school-contact-row"><span class="school-contact-label">Headmaster</span><span class="school-contact-value"><?= $escape($headmaster['full_name'] ?: 'Not provided') ?></span></div>
                        <div class="school-contact-row"><span class="school-contact-label">Contact</span><span class="school-contact-value"><?= $escape($headmaster['contact'] ?: 'Not provided') ?></span></div>
                        <div class="school-contact-row"><span class="school-contact-label">Email</span><span class="school-contact-value"><?= $escape($headmaster['email'] ?: 'Not provided') ?></span></div>
                    </div>
                <?php else: ?>
                    School contact details are not currently available.
                <?php endif; ?>
            </section>
        </div>
        <footer class="footer">Together for a Brighter Future</footer>
    </article>
<?php endif; ?>
</main>
</body>
</html>
