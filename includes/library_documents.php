<?php

function library_ensure_table(PDO $pdo): void
{
    $pdo->exec("CREATE TABLE IF NOT EXISTS library_documents (
        id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        title VARCHAR(180) NOT NULL,
        description TEXT NULL,
        original_name VARCHAR(255) NOT NULL,
        file_path VARCHAR(255) NOT NULL,
        file_mime VARCHAR(100) NOT NULL,
        created_by_user_id INT UNSIGNED NOT NULL,
        created_by_role VARCHAR(24) NOT NULL,
        status VARCHAR(16) NOT NULL DEFAULT 'pending',
        reviewed_by_user_id INT UNSIGNED NULL,
        reviewed_at TIMESTAMP NULL DEFAULT NULL,
        created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
        INDEX library_status_created (status, created_at),
        INDEX library_creator_created (created_by_user_id, created_at)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}

function library_escape($value): string
{
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}

function library_upload_mime(string $temporaryPath, string $originalName): array
{
    $mime = (new finfo(FILEINFO_MIME_TYPE))->file($temporaryPath);
    $extension = strtolower(pathinfo($originalName, PATHINFO_EXTENSION));
    $allowed = [
        'application/pdf' => 'pdf',
        'application/msword' => 'doc',
        'image/jpeg' => 'jpg',
        'image/png' => 'png',
        'image/gif' => 'gif',
        'image/webp' => 'webp',
    ];

    if (isset($allowed[$mime])) {
        $valid_extensions = $mime === 'image/jpeg' ? ['jpg', 'jpeg'] : [$allowed[$mime]];
        if (!in_array($extension, $valid_extensions, true)) {
            throw new RuntimeException('The file extension does not match the selected file type.');
        }
        return [$mime, $allowed[$mime]];
    }

    if ($extension === 'doc' && in_array($mime, ['application/x-ole-storage', 'application/octet-stream', 'application/vnd.ms-office'], true)) {
        $handle = fopen($temporaryPath, 'rb');
        $signature = $handle ? fread($handle, 8) : false;
        if (is_resource($handle)) {
            fclose($handle);
        }
        if ($signature === hex2bin('D0CF11E0A1B11AE1')) {
            return ['application/msword', 'doc'];
        }
    }

    if ($extension === 'docx' && in_array($mime, ['application/zip', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document'], true)) {
        if (!class_exists('ZipArchive')) {
            throw new RuntimeException('DOCX uploads are unavailable because ZIP support is not enabled on the server.');
        }
        $archive = new ZipArchive();
        if ($archive->open($temporaryPath) !== true) {
            throw new RuntimeException('The selected Word document is not a valid DOCX file.');
        }
        $is_docx = $archive->locateName('[Content_Types].xml') !== false
            && $archive->locateName('word/document.xml') !== false;
        $archive->close();
        if ($is_docx) {
            return ['application/vnd.openxmlformats-officedocument.wordprocessingml.document', 'docx'];
        }
    }

    throw new RuntimeException('Choose a PDF, DOC/DOCX, JPG, PNG, GIF, or WebP file.');
}

function library_create_document(
    PDO $pdo,
    array $upload,
    string $title,
    string $description,
    int $userId,
    string $role,
    string $status
): int {
    $title = trim($title);
    $description = trim($description);
    if ($title === '' || strlen($title) > 180) {
        throw new RuntimeException('Enter a title of 1 to 180 characters.');
    }
    if (strlen($description) > 4000) {
        throw new RuntimeException('Keep the description under 4,000 characters.');
    }
    if (!in_array($role, ['teacher', 'headmaster'], true) || !in_array($status, ['pending', 'approved'], true)) {
        throw new RuntimeException('The Library post details are invalid.');
    }
    $upload_error = (int) ($upload['error'] ?? UPLOAD_ERR_NO_FILE);
    if ($upload_error === UPLOAD_ERR_INI_SIZE || $upload_error === UPLOAD_ERR_FORM_SIZE) {
        throw new RuntimeException('The selected file exceeds the server upload limit.');
    }
    if ($upload_error === UPLOAD_ERR_NO_FILE) {
        throw new RuntimeException('Choose one document or picture that uploaded successfully.');
    }
    if ($upload_error !== UPLOAD_ERR_OK) {
        throw new RuntimeException('The selected file did not upload completely. Please try again.');
    }
    if ((int) ($upload['size'] ?? 0) <= 0 || (int) $upload['size'] > 20 * 1024 * 1024) {
        throw new RuntimeException('Each Library file must be smaller than 20 MB.');
    }
    $temporary_path = (string) ($upload['tmp_name'] ?? '');
    if ($temporary_path === '' || !is_uploaded_file($temporary_path)) {
        throw new RuntimeException('The uploaded file could not be verified.');
    }

    $original_name = basename(str_replace('\\', '/', (string) ($upload['name'] ?? 'document')));
    [$mime, $extension] = library_upload_mime($temporary_path, $original_name);
    $root = dirname(__DIR__);
    $directory = $root . DIRECTORY_SEPARATOR . 'uploads' . DIRECTORY_SEPARATOR . 'library';
    if (!is_dir($directory) && !mkdir($directory, 0755, true) && !is_dir($directory)) {
        throw new RuntimeException('Could not prepare the Library file folder.');
    }

    $relative_path = 'uploads/library/' . bin2hex(random_bytes(16)) . '.' . $extension;
    $absolute_path = $root . DIRECTORY_SEPARATOR . str_replace('/', DIRECTORY_SEPARATOR, $relative_path);
    if (!move_uploaded_file($temporary_path, $absolute_path)) {
        throw new RuntimeException('Could not save the selected Library file.');
    }

    $original_name = preg_replace('/[\x00-\x1F\x7F]/', '', $original_name);
    $original_name = substr((string) $original_name, 0, 255);
    if ($original_name === '') {
        $original_name = 'document.' . $extension;
    }

    try {
        $stmt = $pdo->prepare("INSERT INTO library_documents
            (title, description, original_name, file_path, file_mime, created_by_user_id, created_by_role, status, reviewed_by_user_id, reviewed_at)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
        $is_published = $status === 'approved';
        $stmt->execute([
            $title,
            $description !== '' ? $description : null,
            $original_name,
            $relative_path,
            $mime,
            $userId,
            $role,
            $status,
            $is_published ? $userId : null,
            $is_published ? date('Y-m-d H:i:s') : null,
        ]);
        return (int) $pdo->lastInsertId();
    } catch (Throwable $error) {
        if (is_file($absolute_path) && !unlink($absolute_path)) {
            error_log('Could not remove an unregistered Library upload: ' . $absolute_path);
        }
        throw $error;
    }
}

function library_document_absolute_path(array $document): string
{
    $relative_path = (string) ($document['file_path'] ?? '');
    if (!preg_match('#^uploads/library/[a-f0-9]{32}\.(pdf|doc|docx|jpg|png|gif|webp)$#', $relative_path)) {
        throw new RuntimeException('The Library file path is invalid.');
    }
    $root = realpath(dirname(__DIR__) . DIRECTORY_SEPARATOR . 'uploads' . DIRECTORY_SEPARATOR . 'library');
    $path = realpath(dirname(__DIR__) . DIRECTORY_SEPARATOR . str_replace('/', DIRECTORY_SEPARATOR, $relative_path));
    if ($root === false || $path === false || !is_file($path)) {
        throw new RuntimeException('The Library file is missing.');
    }
    $root_prefix = rtrim($root, DIRECTORY_SEPARATOR) . DIRECTORY_SEPARATOR;
    if (!str_starts_with(strtolower($path), strtolower($root_prefix))) {
        throw new RuntimeException('The Library file path is invalid.');
    }
    return $path;
}

function library_stream_document(array $document, bool $inline): void
{
    $allowed_mimes = [
        'application/pdf',
        'application/msword',
        'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
        'image/jpeg',
        'image/png',
        'image/gif',
        'image/webp',
    ];
    $mime = (string) ($document['file_mime'] ?? '');
    if (!in_array($mime, $allowed_mimes, true)) {
        http_response_code(415);
        exit;
    }
    if ($inline && !($mime === 'application/pdf' || str_starts_with($mime, 'image/'))) {
        http_response_code(415);
        exit;
    }

    $path = library_document_absolute_path($document);
    $filename = basename(str_replace('\\', '/', (string) ($document['original_name'] ?? 'library-file')));
    $filename = preg_replace('/[\x00-\x1F\x7F]/', '', $filename);
    $fallback_name = preg_replace('/[^A-Za-z0-9._-]/', '_', (string) $filename);
    header('Content-Type: ' . $mime);
    header('X-Content-Type-Options: nosniff');
    header('Cache-Control: private, no-store, max-age=0');
    header('Content-Length: ' . (string) filesize($path));
    header(
        'Content-Disposition: ' . ($inline ? 'inline' : 'attachment')
        . '; filename="' . $fallback_name . '"; filename*=UTF-8\'\'' . rawurlencode((string) $filename)
    );
    readfile($path);
    exit;
}

function library_docx_property_enabled(DOMElement $run, DOMXPath $xpath, string $property_name): bool
{
    $property = $xpath->query('./w:rPr/w:' . $property_name, $run)->item(0);
    if (!($property instanceof DOMElement)) {
        return false;
    }
    $value = strtolower($property->getAttributeNS(
        'http://schemas.openxmlformats.org/wordprocessingml/2006/main',
        'val'
    ));
    return $value === '' || !in_array($value, ['0', 'false', 'off', 'none'], true);
}

function library_docx_inline_html(DOMNode $node, DOMXPath $xpath): string
{
    if (!($node instanceof DOMElement)) {
        return '';
    }
    if ($node->localName === 't' || $node->localName === 'delText') {
        return htmlspecialchars($node->textContent, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
    }
    if ($node->localName === 'tab') {
        return '<span class="docx-tab">&emsp;&emsp;</span>';
    }
    if ($node->localName === 'br' || $node->localName === 'cr') {
        return '<br>';
    }
    if (in_array($node->localName, [
        'drawing', 'pict', 'object', 'pPr', 'rPr', 'sectPr', 'numPr',
        'bookmarkStart', 'bookmarkEnd', 'proofErr',
    ], true)) {
        return '';
    }
    if ($node->localName === 'r') {
        $content = '';
        foreach ($node->childNodes as $child) {
            $content .= library_docx_inline_html($child, $xpath);
        }
        if ($content === '') {
            return '';
        }
        if (library_docx_property_enabled($node, $xpath, 'b')) {
            $content = '<strong>' . $content . '</strong>';
        }
        if (library_docx_property_enabled($node, $xpath, 'i')) {
            $content = '<em>' . $content . '</em>';
        }
        if (library_docx_property_enabled($node, $xpath, 'u')) {
            $content = '<u>' . $content . '</u>';
        }
        if (library_docx_property_enabled($node, $xpath, 'strike')) {
            $content = '<s>' . $content . '</s>';
        }
        $vertical_alignment = $xpath->query('./w:rPr/w:vertAlign', $node)->item(0);
        if ($vertical_alignment instanceof DOMElement) {
            $vertical_value = $vertical_alignment->getAttributeNS(
                'http://schemas.openxmlformats.org/wordprocessingml/2006/main',
                'val'
            );
            if ($vertical_value === 'superscript') {
                $content = '<sup>' . $content . '</sup>';
            } elseif ($vertical_value === 'subscript') {
                $content = '<sub>' . $content . '</sub>';
            }
        }
        return $content;
    }

    $content = '';
    foreach ($node->childNodes as $child) {
        $content .= library_docx_inline_html($child, $xpath);
    }
    return $content;
}

function library_docx_paragraph_html(DOMElement $paragraph, DOMXPath $xpath): string
{
    $style_node = $xpath->query('./w:pPr/w:pStyle', $paragraph)->item(0);
    $style_id = $style_node instanceof DOMElement
        ? strtolower((string) preg_replace(
            '/[^a-z0-9]/',
            '',
            $style_node->getAttributeNS('http://schemas.openxmlformats.org/wordprocessingml/2006/main', 'val')
        ))
        : '';
    $tag = match ($style_id) {
        'title', 'heading1' => 'h1',
        'heading2' => 'h2',
        'heading3' => 'h3',
        'heading4', 'heading5', 'heading6' => 'h4',
        default => 'p',
    };
    $classes = [];
    if ($style_id === 'subtitle') {
        $classes[] = 'docx-subtitle';
    }
    $alignment_node = $xpath->query('./w:pPr/w:jc', $paragraph)->item(0);
    if ($alignment_node instanceof DOMElement) {
        $alignment = $alignment_node->getAttributeNS(
            'http://schemas.openxmlformats.org/wordprocessingml/2006/main',
            'val'
        );
        $alignment_class = match ($alignment) {
            'center' => 'docx-align-center',
            'right', 'end' => 'docx-align-right',
            'both', 'distribute' => 'docx-align-justify',
            default => '',
        };
        if ($alignment_class !== '') {
            $classes[] = $alignment_class;
        }
    }
    $content = library_docx_inline_html($paragraph, $xpath);
    if ($xpath->query('./w:pPr/w:numPr', $paragraph)->length > 0) {
        $content = '<span class="docx-list-marker" aria-hidden="true">&bull;</span>' . $content;
    }
    if (trim(strip_tags($content)) === '') {
        $content = '<br>';
    }
    $class_attribute = $classes ? ' class="' . implode(' ', $classes) . '"' : '';
    return '<' . $tag . $class_attribute . '>' . $content . '</' . $tag . '>';
}

function library_docx_table_html(DOMElement $table, DOMXPath $xpath): string
{
    $rows = '';
    foreach ($table->childNodes as $row) {
        if (!($row instanceof DOMElement) || $row->localName !== 'tr') {
            continue;
        }
        $cells = '';
        foreach ($row->childNodes as $cell) {
            if (!($cell instanceof DOMElement) || $cell->localName !== 'tc') {
                continue;
            }
            $cell_content = '';
            foreach ($cell->childNodes as $block) {
                if ($block instanceof DOMElement) {
                    $cell_content .= library_docx_block_html($block, $xpath);
                }
            }
            $cells .= '<td>' . ($cell_content !== '' ? $cell_content : '<p><br></p>') . '</td>';
        }
        if ($cells !== '') {
            $rows .= '<tr>' . $cells . '</tr>';
        }
    }
    return $rows === '' ? '' : '<table><tbody>' . $rows . '</tbody></table>';
}

function library_docx_block_html(DOMElement $block, DOMXPath $xpath): string
{
    if ($block->localName === 'p') {
        return library_docx_paragraph_html($block, $xpath);
    }
    if ($block->localName === 'tbl') {
        return library_docx_table_html($block, $xpath);
    }
    return '';
}

function library_docx_xml_document(array $document, int $maximum_xml_size = 8 * 1024 * 1024): DOMDocument
{
    if ((string) ($document['file_mime'] ?? '') !== 'application/vnd.openxmlformats-officedocument.wordprocessingml.document') {
        throw new RuntimeException('Only DOCX files can be rendered as Word previews.');
    }
    if (!class_exists('ZipArchive') || !class_exists('DOMDocument')) {
        throw new RuntimeException('DOCX preview requires ZIP and XML support on this server.');
    }

    $archive = new ZipArchive();
    if ($archive->open(library_document_absolute_path($document)) !== true) {
        throw new RuntimeException('The Word document could not be opened.');
    }
    $entry = $archive->statName('word/document.xml');
    if (!is_array($entry) || (int) ($entry['size'] ?? 0) > $maximum_xml_size) {
        $archive->close();
        throw new RuntimeException('The Word document is too large to preview.');
    }
    $xml = $archive->getFromName('word/document.xml');
    $archive->close();
    if (!is_string($xml) || $xml === '' || strlen($xml) > $maximum_xml_size) {
        throw new RuntimeException('The Word document content could not be read.');
    }
    if (stripos($xml, '<!DOCTYPE') !== false || stripos($xml, '<!ENTITY') !== false) {
        throw new RuntimeException('The Word document contains unsupported XML declarations.');
    }

    $xml_document = new DOMDocument();
    $previous_libxml_setting = libxml_use_internal_errors(true);
    try {
        $loaded = $xml_document->loadXML($xml, LIBXML_NONET | LIBXML_COMPACT);
    } finally {
        libxml_clear_errors();
        libxml_use_internal_errors($previous_libxml_setting);
    }
    if (!$loaded) {
        throw new RuntimeException('The Word document content is invalid.');
    }

    return $xml_document;
}

function library_docx_excerpt(array $document): string
{
    $xml_document = library_docx_xml_document($document);
    $xpath = new DOMXPath($xml_document);
    $xpath->registerNamespace('w', 'http://schemas.openxmlformats.org/wordprocessingml/2006/main');
    $paragraphs = $xpath->query('/w:document/w:body//w:p');
    $parts = [];
    foreach ($paragraphs as $paragraph) {
        $text = trim((string) preg_replace('/\s+/u', ' ', $paragraph->textContent));
        if ($text !== '') {
            $parts[] = $text;
        }
        if (mb_strlen(implode(' ', $parts), 'UTF-8') >= 260) {
            break;
        }
    }
    $excerpt = implode(' ', $parts);
    if ($excerpt === '') {
        return 'No text preview available.';
    }
    if (mb_strlen($excerpt, 'UTF-8') > 260) {
        $excerpt = rtrim(mb_substr($excerpt, 0, 257, 'UTF-8')) . '...';
    }
    return $excerpt;
}

function library_pdf_excerpt(array $document): string
{
    if ((string) ($document['file_mime'] ?? '') !== 'application/pdf') {
        throw new RuntimeException('Only PDF files can be rendered as PDF previews.');
    }

    $path = library_document_absolute_path($document);
    $file_size = filesize($path);
    if ($file_size === false || $file_size > 8 * 1024 * 1024) {
        throw new RuntimeException('The PDF is too large to preview here.');
    }

    try {
        $pdf = (new \Smalot\PdfParser\Parser())->parseFile($path);
        $text = $pdf->getText(1);
    } catch (Exception $error) {
        throw new RuntimeException('The PDF text could not be extracted.', 0, $error);
    }

    $normalized_text = preg_replace('/\s+/u', ' ', $text);
    if (!is_string($normalized_text)) {
        $normalized_text = preg_replace('/\s+/', ' ', $text) ?: '';
    }
    $excerpt = trim($normalized_text);
    if ($excerpt === '') {
        return 'No selectable text is available in this PDF.';
    }
    if (mb_strlen($excerpt, 'UTF-8') > 260) {
        $excerpt = rtrim(mb_substr($excerpt, 0, 257, 'UTF-8')) . '...';
    }
    return $excerpt;
}

function library_docx_preview_html(array $document): string
{
    $xml_document = library_docx_xml_document($document);
    $xpath = new DOMXPath($xml_document);
    $xpath->registerNamespace('w', 'http://schemas.openxmlformats.org/wordprocessingml/2006/main');
    $body = $xpath->query('/w:document/w:body')->item(0);
    if (!($body instanceof DOMElement)) {
        throw new RuntimeException('The Word document has no readable content.');
    }
    $content = '';
    foreach ($body->childNodes as $block) {
        if ($block instanceof DOMElement) {
            $content .= library_docx_block_html($block, $xpath);
        }
    }
    if ($content === '') {
        $content = '<p>This document has no readable text.</p>';
    }

    $title = library_escape($document['title'] ?? 'Library document');
    return '<!doctype html><html lang="en"><head><meta charset="utf-8">'
        . '<meta name="viewport" content="width=device-width, initial-scale=1">'
        . '<meta http-equiv="Content-Security-Policy" content="default-src \'none\'; style-src \'unsafe-inline\'; base-uri \'none\'; form-action \'none\'">'
        . '<title>' . $title . '</title><style>'
        . '*,*::before,*::after{box-sizing:border-box}body{margin:0;background:#fff;color:#292522;font:16px/1.65 Arial,sans-serif}'
        . '.docx-content{max-width:900px;margin:0 auto;padding:32px 40px 56px;overflow-wrap:anywhere}'
        . '.docx-content h1,.docx-content h2,.docx-content h3,.docx-content h4{line-height:1.3;margin:1.2em 0 .55em}'
        . '.docx-content h1{font-size:1.8rem}.docx-content h2{font-size:1.5rem}.docx-content h3{font-size:1.25rem}.docx-content h4{font-size:1.1rem}'
        . '.docx-content p{margin:0 0 .85em;white-space:pre-wrap}.docx-content .docx-subtitle{color:#766d63;font-size:1.1rem}'
        . '.docx-content .docx-align-center{text-align:center}.docx-content .docx-align-right{text-align:right}.docx-content .docx-align-justify{text-align:justify}'
        . '.docx-list-marker{display:inline-block;margin-right:.55em}.docx-tab{white-space:pre}'
        . '.docx-content table{width:100%;border-collapse:collapse;margin:1em 0}.docx-content td{border:1px solid #d9d2c8;padding:7px 9px;vertical-align:top}'
        . '@media(max-width:600px){.docx-content{padding:22px 18px 38px;font-size:.95rem}}'
        . '</style></head><body><main class="docx-content">' . $content . '</main></body></html>';
}

