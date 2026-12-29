<?php
require_once __DIR__ . '/db/db_connect.php';

$school_name = 'NKUM A.W.M.A \'B\' Basic School';
try {
    $settings = $pdo->query("SELECT setting_key, setting_value FROM settings WHERE setting_key IN ('school_name', 'school_logo')")->fetchAll(PDO::FETCH_KEY_PAIR);
    $school_name = $settings['school_name'] ?? $school_name;
} catch (Throwable $e) {
    // Use the school default if settings are unavailable.
}
function terms_escape($value): string
{
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}
?><!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Payment Terms | <?= terms_escape($school_name) ?></title>
    <link rel="icon" type="image/png" href="<?= e(gss_url('assets/images/favicon.png')) ?>">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <style>
        body { background: #f4f7fa; color: #243447; }
        .terms-shell { max-width: 900px; margin: 2.5rem auto; }
        .terms-card { background: #fff; border-top: 5px solid #ffc107; border-radius: 14px; box-shadow: 0 12px 35px rgba(13, 71, 161, .1); }
        .terms-card h1, .terms-card h2 { color: #093071; }
        .terms-card h2 { font-size: 1.15rem; margin-top: 1.75rem; }
        .terms-card li { margin-bottom: .7rem; line-height: 1.6; }
        .notice { background: #fff8e1; border-left: 4px solid #ffc107; border-radius: 8px; padding: 1rem 1.1rem; }
    </style>
</head>
<body>
<main class="terms-shell px-3">
    <article class="terms-card p-4 p-md-5">
        <div class="d-flex align-items-center gap-2 text-primary mb-3"><i class="bi bi-file-earmark-text fs-3"></i><span class="fw-semibold">Admission payment information</span></div>
        <h1 class="h2">Payment Terms and Conditions</h1>
        <p class="text-secondary">Please read these terms before completing a student admission payment at <?= terms_escape($school_name) ?>.</p>
        <div class="notice"><strong>Important:</strong> All admission payments made through this form are final and non-refundable.</div>
        <h2>1. Non-refundable payment</h2>
        <ul>
            <li>Payment made for admission, registration, or related school charges cannot be refunded after the transaction is completed.</li>
            <li>Changing your mind, failing to complete admission, or not taking up an offered place does not create an automatic right to a refund.</li>
            <li>Do not make a payment until the student information, selected class, and amount are correct.</li>
        </ul>
        <h2>2. Payment processing</h2>
        <ul>
            <li>Online payments are processed securely by Paystack. <?= terms_escape($school_name) ?> does not store your card or mobile-money PIN.</li>
            <li>A payment is treated as complete only after Paystack confirms it and the school system verifies the transaction on the server.</li>
            <li>Keep your payment reference and confirmation message for your records.</li>
        </ul>
        <h2>3. Failed or interrupted transactions</h2>
        <ul>
            <li>If money was deducted but the admission form does not show a completed payment, do not pay again immediately. Contact the school with your payment reference so the transaction can be checked.</li>
            <li>A failed, cancelled, or reversed transaction does not complete admission. Any reversal is handled by the payment provider under its applicable process.</li>
        </ul>
        <h2>4. Admission review</h2>
        <ul>
            <li>Submitting payment does not guarantee admission. The school may review the application and supporting information before confirming placement.</li>
            <li>False, incomplete, or inaccurate information may delay or invalidate the application.</li>
            <li>Any additional approved school charges must be communicated by the school and paid through an authorized channel.</li>
        </ul>
        <h2>5. Agreement</h2>
        <p>By checking the agreement box in the admission payment step, you confirm that you have read, understood, and accepted these terms and conditions.</p>
        <a class="btn btn-primary mt-3" href="javascript:window.close();"><i class="bi bi-arrow-left"></i> Return to admission</a>
    </article>
</main>
</body>
</html>
