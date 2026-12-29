<?php
require_once __DIR__ . '/../staff/includes/auth_functions.php';
$pageTitle = $pageTitle ?? 'NKUM A.W.M.A \'B\' Basic School Store';
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title><?= htmlspecialchars($pageTitle, ENT_QUOTES, 'UTF-8') ?></title>

    <link
        rel="icon"
        type="image/png"
        href="<?= e(gss_url('assets/images/favicon.png')) ?>"
    >
 
    <meta
        name="description"
        content="NKUM A.W.M.A 'B' Basic School's official store — shop uniforms, books and supplies with guest checkout, or sign in to the staff portal."
    >

    <!-- Bootstrap 5.3 -->
    <link
        rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    >

    <!-- Bootstrap Icons -->
    <link
        rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
    >

    <!-- Font Awesome -->
    <link
        rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"
    >

    <!-- Custom theme -->
    <link rel="stylesheet" href="assets/css/premium.css">
    <?php if (!empty($pageStylesheet)): ?>
        <link rel="stylesheet" href="<?= e(gss_url($pageStylesheet)) ?>">
    <?php endif; ?>
</head>
