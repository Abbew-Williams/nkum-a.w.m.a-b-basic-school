<?php

$root = realpath(__DIR__);
$assetRoot = realpath($root . DIRECTORY_SEPARATOR . 'assets');
$method = strtoupper($_SERVER['REQUEST_METHOD'] ?? 'GET');

if ($method !== 'GET' && $method !== 'HEAD') {
    http_response_code(405);
    exit;
}

$requestPath = rawurldecode(parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH) ?: '/');

if ($requestPath === '/' || $requestPath === '/index.php') {
    require $root . DIRECTORY_SEPARATOR . 'index.php';
    exit;
}

if (strpos($requestPath, '/assets/') === 0 && $assetRoot !== false) {
    $assetPath = realpath($root . DIRECTORY_SEPARATOR . str_replace('/', DIRECTORY_SEPARATOR, ltrim($requestPath, '/')));
    $assetPrefix = rtrim($assetRoot, DIRECTORY_SEPARATOR) . DIRECTORY_SEPARATOR;
    $allowedExtensions = ['css', 'gif', 'ico', 'jpeg', 'jpg', 'js', 'png', 'svg', 'ttf', 'webp', 'woff', 'woff2'];

    if (
        $assetPath !== false
        && stripos($assetPath, $assetPrefix) === 0
        && is_file($assetPath)
        && in_array(strtolower(pathinfo($assetPath, PATHINFO_EXTENSION)), $allowedExtensions, true)
    ) {
        return false;
    }
}

http_response_code(404);
exit;
