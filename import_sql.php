<?php
$host = '127.0.0.1';
$port = 3308;
$db   = 'apartement_db';
$user = 'root';
$pass = '';

try {
    $pdo = new PDO("mysql:host=$host;port=$port;dbname=$db;charset=utf8", $user, $pass);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    $files = [
        'db_from_prod/units (1).sql',
        'db_from_prod/unit_base_rates (1).sql',
        'db_from_prod/guests.sql',
        'db_from_prod/occupancy_snapshots.sql'
    ];
    
    $pdo->exec("SET FOREIGN_KEY_CHECKS = 0;");
    $pdo->exec("DROP TABLE IF EXISTS units;");
    $pdo->exec("DROP TABLE IF EXISTS unit_base_rates;");
    $pdo->exec("DROP TABLE IF EXISTS guests;");
    $pdo->exec("DROP TABLE IF EXISTS occupancy_snapshots;");
    
    foreach ($files as $file) {
        echo "Mengimpor $file...\n";
        $sql = file_get_contents($file);
        $pdo->exec($sql);
        echo "Berhasil mengimpor $file\n";
    }
    
    $pdo->exec("SET FOREIGN_KEY_CHECKS = 1;");
    echo "Semua file berhasil diimport!\n";
    
} catch (PDOException $e) {
    echo "Gagal: " . $e->getMessage() . "\n";
}
