<?php

$DB_HOST = getenv('DB_HOST') ?: 'sql303.infinityfree.com';
$DB_NAME = getenv('DB_NAME') ?: 'if0_43597610_db_sanggar';
$DB_USER = getenv('DB_USER') ?: 'if0_43597610';
$DB_PASS = getenv('DB_PASS') ?: 'gysT83eKEGYrv';

try {
    $pdo = new PDO(
        "mysql:host={$DB_HOST};dbname={$DB_NAME};charset=utf8mb4",
        $DB_USER,
        $DB_PASS,
        [
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES   => false,
        ]
    );
} catch (PDOException $e) {
    error_log('DB error: ' . $e->getMessage());
    http_response_code(500);
    exit('Koneksi database gagal. Periksa pengaturan di includes/db.php dan pastikan database sudah di-import.');
}
