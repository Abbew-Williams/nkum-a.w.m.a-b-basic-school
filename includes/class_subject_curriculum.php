<?php

function school_class_subject_curriculum(): array
{
    $early_year_subjects = [
        'Language and Literacy',
        'Numeracy',
        'Creative Arts',
        'Our World and Our People (OWOP)',
    ];
    $primary_1_to_3_subjects = [
        'English Language',
        'Numeracy',
        'Creative Arts',
        'History',
        'Science',
        'Our World and Our People (OWOP)',
        'Religious and Moral Education (RME)',
    ];
    $primary_4_to_6_subjects = [
        'English Language',
        'Ghanaian Language',
        'Mathematics',
        'Science',
        'Creative Arts',
        'History',
        'Computing',
        'Religious and Moral Education (RME)',
    ];
    $jhs_subjects = [
        'English Language',
        'Mathematics',
        'Integrated Science',
        'Social Studies',
        'Ghanaian Language',
        'Religious and Moral Education (RME)',
        'Computing',
        'Career Technology',
        'Creative Arts and Design',
    ];

    return [
        'Nursery 1' => $early_year_subjects,
        'Nursery 2' => $early_year_subjects,
        'KG 1' => $early_year_subjects,
        'KG 2' => $early_year_subjects,
        'Basic 1' => $primary_1_to_3_subjects,
        'Basic 2' => $primary_1_to_3_subjects,
        'Basic 3' => $primary_1_to_3_subjects,
        'Basic 4' => $primary_4_to_6_subjects,
        'Basic 5' => $primary_4_to_6_subjects,
        'Basic 6' => $primary_4_to_6_subjects,
        'Basic 7' => $jhs_subjects,
        'Basic 8' => $jhs_subjects,
        'Basic 9' => $jhs_subjects,
    ];
}
