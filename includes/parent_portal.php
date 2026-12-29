<?php

function parent_portal_normalize_contact(?string $contact): string
{
    $digits = preg_replace('/\D+/', '', trim((string) $contact));
    if (str_starts_with($digits, '0') && strlen($digits) === 10) {
        return '233' . substr($digits, 1);
    }
    if (strlen($digits) === 9) return '233' . $digits;
    return $digits;
}

function parent_portal_accessible_student_ids(PDO $pdo, array $parent): array
{
    $parent_student_id = trim((string) ($parent['student_id'] ?? ''));
    if ($parent_student_id === '' || (int) ($parent['must_change_password'] ?? 1) !== 0) return [];

    $parent_email = strtolower(trim((string) ($parent['email'] ?? '')));
    $parent_contact = parent_portal_normalize_contact($parent['contact'] ?? null);
    $parent_role = strtolower(trim((string) ($parent['role'] ?? '')));
    $stmt = $pdo->query(
        "SELECT p.student_id, p.role AS parent_role, p.email AS parent_email, p.contact AS parent_contact,
                s.id AS student_pk, s.admission_number, s.father_email, s.father_contact, s.mother_email, s.mother_contact
         FROM parents p
         INNER JOIN students s ON s.admission_number = p.student_id
         WHERE p.must_change_password = 0
           AND p.student_id IS NOT NULL AND TRIM(p.student_id) <> ''
           AND s.status = 'active'"
    );

    $student_ids = [];
    foreach ($stmt->fetchAll(PDO::FETCH_ASSOC) as $row) {
        $student_id = trim((string) $row['student_id']);
        if (strcasecmp($student_id, $parent_student_id) === 0) {
            $student_ids[(int) $row['student_pk']] = (int) $row['student_pk'];
            continue;
        }

        $candidate_role = strtolower(trim((string) ($row['parent_role'] ?? '')));
        if ($parent_role !== '' && $candidate_role !== '' && $candidate_role !== $parent_role) continue;

        $guardian_emails = match ($candidate_role) {
            'father' => [$row['father_email']],
            'mother' => [$row['mother_email']],
            default => [$row['father_email'], $row['mother_email']],
        };
        $guardian_contacts = match ($candidate_role) {
            'father' => [$row['father_contact']],
            'mother' => [$row['mother_contact']],
            default => [$row['father_contact'], $row['mother_contact']],
        };

        $same_email = $parent_email !== '' && (
            strtolower(trim((string) ($row['parent_email'] ?? ''))) === $parent_email
            || count(array_filter(
                $guardian_emails,
                static fn ($email): bool => strtolower(trim((string) $email)) === $parent_email
            )) > 0
        );
        $same_contact = $parent_contact !== '' && (
            parent_portal_normalize_contact($row['parent_contact'] ?? null) === $parent_contact
            || count(array_filter(
                $guardian_contacts,
                static fn ($contact): bool => parent_portal_normalize_contact($contact) === $parent_contact
            )) > 0
        );

        if ($same_email || $same_contact) {
            $student_ids[(int) $row['student_pk']] = (int) $row['student_pk'];
        }
    }

    return array_values($student_ids);
}
