START TRANSACTION;

-- ==================================================
-- Baris 2: Pamuji
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9406-ccd728', 42, 319, 15, 15, 
    'Pamuji', '2026-04-26', '2027-04-26', 'yearly', 1, 365, 
    'checked_in', 25000000, 25000000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 25000000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 319, 15, '2026-04-26 00:00:00', '2026-04-26 00:00:00', 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-04-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-04-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-04-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-04-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-04-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-07-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-08-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-09-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-10-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-11-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-12-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-01-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-02-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-03-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2027-04-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 4: Davin
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4588-e34c43', 7, 320, 15, 15, 
    'Davin', '2026-04-28', '2026-05-28', 'monthly', 1, 30, 
    'checked_out', 2000000, 2000000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 2000000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 320, 15, '2026-04-28 00:00:00', '2026-04-28 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 320, 15, '2026-05-28 00:00:00', '2026-05-28 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-04-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-04-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-04-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (7, '2026-05-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 5: Rafly
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2985-19f8ef', 46, 321, 15, 15, 
    'Rafly', '2026-04-29', '2026-04-30', 'daily', 1, 1, 
    'checked_out', 325000, 325000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 325000, 'IDR', 'full', '2026-04-29 22:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 321, 15, '2026-04-29 22:00:00', '2026-04-29 22:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 321, 15, '2026-04-30 21:12:00', '2026-04-30 21:12:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (46, '2026-04-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration', '2026-04-29 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration', '2026-04-29 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration', '2026-04-29 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration', '2026-04-29 22:00:00', NOW(), NOW());

-- ==================================================
-- Baris 6: Fuat Imran
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8106-520e54', 50, 322, 15, 15, 
    'Fuat Imran', '2026-04-30', '2027-04-30', 'yearly', 1, 365, 
    'checked_in', 25000000, 25000000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 6500000, 'IDR', 'partial', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 322, 15, '2026-04-30 00:00:00', '2026-04-30 00:00:00', 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-04-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-06-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-07-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-08-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-09-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-10-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-11-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-12-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-01-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-02-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-03-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2027-04-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 7: Nur
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9426-a89feb', 15, 323, 15, 15, 
    'Nur', '2026-04-30', '2026-05-01', 'daily', 1, 1, 
    'checked_out', 300000, 300000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 300000, 'IDR', 'full', '2026-04-30 09:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 323, 15, '2026-04-30 09:00:00', '2026-04-30 09:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 323, 15, '2026-05-01 06:00:00', '2026-05-01 06:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (15, '2026-04-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration', '2026-04-30 09:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration', '2026-04-30 09:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration', '2026-04-30 09:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration', '2026-04-30 09:00:00', NOW(), NOW());

-- ==================================================
-- Baris 8: Okta
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7806-e1447d', 3, 274, 15, 15, 
    'Okta', '2026-04-30', '2026-05-01', 'daily', 1, 1, 
    'checked_out', 325000, 325000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 325000, 'IDR', 'full', '2026-04-30 11:08:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 274, 15, '2026-04-30 11:08:00', '2026-04-30 11:08:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 274, 15, '2026-05-01 10:00:00', '2026-05-01 10:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (3, '2026-04-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration', '2026-04-30 11:08:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration', '2026-04-30 11:08:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration', '2026-04-30 11:08:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration', '2026-04-30 11:08:00', NOW(), NOW());

-- ==================================================
-- Baris 10: Putri
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5406-37c17c', 31, 71, 15, 15, 
    'Putri', '2026-05-01', '2026-05-02', 'daily', 1, 1, 
    'checked_out', 300000, 300000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 300000, 'IDR', 'full', '2026-05-01 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 71, 15, '2026-05-01 19:00:00', '2026-05-01 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 71, 15, '2026-05-02 18:00:00', '2026-05-02 18:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (31, '2026-05-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration', '2026-05-01 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration', '2026-05-01 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration', '2026-05-01 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration', '2026-05-01 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 11: Ryan
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3873-ccc2d4', 34, 289, 15, 15, 
    'Ryan', '2026-05-01', '2026-05-02', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-01 23:51:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 289, 15, '2026-05-01 23:51:00', '2026-05-01 23:51:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 289, 15, '2026-05-02 21:00:00', '2026-05-02 21:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (34, '2026-05-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration', '2026-05-01 23:51:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration', '2026-05-01 23:51:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration', '2026-05-01 23:51:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration', '2026-05-01 23:51:00', NOW(), NOW());

-- ==================================================
-- Baris 12: Weny
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3973-38b138', 47, 324, 15, 15, 
    'Weny', '2026-05-01', '2026-05-02', 'daily', 1, 1, 
    'checked_out', 325000, 325000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 325000, 'IDR', 'full', '2026-05-01 01:04:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 324, 15, '2026-05-01 01:04:00', '2026-05-01 01:04:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 324, 15, '2026-05-02 19:00:00', '2026-05-02 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-05-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration', '2026-05-01 01:04:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration', '2026-05-01 01:04:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration', '2026-05-01 01:04:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration', '2026-05-01 01:04:00', NOW(), NOW());

-- ==================================================
-- Baris 13: Vega
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2586-bcc0f5', 3, 44, 15, 15, 
    'Vega', '2026-05-01', '2026-05-02', 'daily', 1, 1, 
    'checked_out', 475000, 475000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 475000, 'IDR', 'full', '2026-05-01 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 44, 15, '2026-05-01 00:00:00', '2026-05-01 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 44, 15, '2026-05-02 21:00:00', '2026-05-02 21:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (3, '2026-05-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration', '2026-05-01 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration', '2026-05-01 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration', '2026-05-01 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration', '2026-05-01 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 14: Rayza
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2553-f01a52', 15, 325, 15, 15, 
    'Rayza', '2026-05-01', '2026-05-02', 'daily', 1, 1, 
    'checked_out', 300000, 300000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 300000, 'IDR', 'full', '2026-05-01 22:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 325, 15, '2026-05-01 22:00:00', '2026-05-01 22:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 325, 15, '2026-05-02 21:00:00', '2026-05-02 21:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (15, '2026-05-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration', '2026-05-01 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration', '2026-05-01 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration', '2026-05-01 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration', '2026-05-01 22:00:00', NOW(), NOW());

-- ==================================================
-- Baris 15: Indira
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1164-1e003a', 47, 303, 15, 15, 
    'Indira', '2026-05-01', '2026-05-02', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-05-01 08:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 303, 15, '2026-05-01 08:30:00', '2026-05-01 08:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 303, 15, '2026-05-02 08:30:00', '2026-05-02 08:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-05-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration', '2026-05-01 08:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration', '2026-05-01 08:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration', '2026-05-01 08:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration', '2026-05-01 08:30:00', NOW(), NOW());

-- ==================================================
-- Baris 16: Indira
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5168-2ded6d', 47, 303, 15, 15, 
    'Indira', '2026-05-02', '2026-05-03', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-05-02 08:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 303, 15, '2026-05-02 08:30:00', '2026-05-02 08:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 303, 15, '2026-05-03 08:30:00', '2026-05-03 08:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-05-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration', '2026-05-02 08:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration', '2026-05-02 08:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration', '2026-05-02 08:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration', '2026-05-02 08:30:00', NOW(), NOW());

-- ==================================================
-- Baris 17: Indira
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2335-9e4a1d', 47, 303, 15, 15, 
    'Indira', '2026-05-02', '2026-05-03', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-05-02 08:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 303, 15, '2026-05-02 08:30:00', '2026-05-02 08:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 303, 15, '2026-05-03 08:30:00', '2026-05-03 08:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-05-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration', '2026-05-02 08:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration', '2026-05-02 08:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration', '2026-05-02 08:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration', '2026-05-02 08:30:00', NOW(), NOW());

-- ==================================================
-- Baris 18: Achmad
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4866-d0b7fd', 34, 58, 15, 15, 
    'Achmad', '2026-05-02', '2026-05-03', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-02 05:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 58, 15, '2026-05-02 05:00:00', '2026-05-02 05:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 58, 15, '2026-05-03 05:00:00', '2026-05-03 05:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (34, '2026-05-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration', '2026-05-02 05:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration', '2026-05-02 05:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration', '2026-05-02 05:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration', '2026-05-02 05:00:00', NOW(), NOW());

-- ==================================================
-- Baris 19: Dito
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4684-7c780b', 34, 326, 15, 15, 
    'Dito', '2026-05-02', '2026-05-03', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-02 22:20:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 326, 15, '2026-05-02 22:20:00', '2026-05-02 22:20:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 326, 15, '2026-05-03 22:20:00', '2026-05-03 22:20:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (34, '2026-05-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration', '2026-05-02 22:20:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration', '2026-05-02 22:20:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration', '2026-05-02 22:20:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration', '2026-05-02 22:20:00', NOW(), NOW());

-- ==================================================
-- Baris 20: kelvin
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3956-1599fc', 32, 327, 17, 17, 
    'kelvin', '2026-05-02', '2026-05-03', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-02 22:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 327, 17, '2026-05-02 22:30:00', '2026-05-02 22:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 327, 17, '2026-05-03 22:30:00', '2026-05-03 22:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (32, '2026-05-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-02 22:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-02 22:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-02 22:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-02 22:30:00', NOW(), NOW());

-- ==================================================
-- Baris 21: andien
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5129-7f84d8', 43, 328, 17, 17, 
    'andien', '2026-05-02', '2026-05-03', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-02 22:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 328, 17, '2026-05-02 22:00:00', '2026-05-02 22:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 328, 17, '2026-05-03 22:00:00', '2026-05-03 22:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (43, '2026-05-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-02 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-02 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-02 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-02 22:00:00', NOW(), NOW());

-- ==================================================
-- Baris 22: alisia
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6499-e26a02', 37, 329, 17, 17, 
    'alisia', '2026-05-02', '2026-05-03', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-02 23:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 329, 17, '2026-05-02 23:00:00', '2026-05-02 23:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 329, 17, '2026-05-03 23:00:00', '2026-05-03 23:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (37, '2026-05-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-02 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-02 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-02 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-02 23:00:00', NOW(), NOW());

-- ==================================================
-- Baris 23: ika
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5507-56276e', 33, 330, 17, 17, 
    'ika', '2026-05-02', '2026-05-03', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-02 00:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 330, 17, '2026-05-02 00:30:00', '2026-05-02 00:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 330, 17, '2026-05-03 00:30:00', '2026-05-03 00:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (33, '2026-05-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-02 00:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-02 00:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-02 00:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-02 00:30:00', NOW(), NOW());

-- ==================================================
-- Baris 24: balqish
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7941-7b2204', 51, 331, 17, 17, 
    'balqish', '2026-05-02', '2026-05-03', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-02 01:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 331, 17, '2026-05-02 01:00:00', '2026-05-02 01:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 331, 17, '2026-05-03 01:00:00', '2026-05-03 01:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (51, '2026-05-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-02 01:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-02 01:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-02 01:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-02 01:00:00', NOW(), NOW());

-- ==================================================
-- Baris 25: adi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3858-89bd25', 31, 54, 17, 17, 
    'adi', '2026-05-02', '2026-05-03', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-02 00:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 54, 17, '2026-05-02 00:30:00', '2026-05-02 00:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 54, 17, '2026-05-03 00:30:00', '2026-05-03 00:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (31, '2026-05-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-02 00:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-02 00:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-02 00:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-02 00:30:00', NOW(), NOW());

-- ==================================================
-- Baris 26: mirza
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1958-c7c962', 47, 332, 17, 17, 
    'mirza', '2026-05-02', '2026-05-03', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-02 16:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 332, 17, '2026-05-02 16:30:00', '2026-05-02 16:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 332, 17, '2026-05-03 16:30:00', '2026-05-03 16:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-05-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-02 16:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-02 16:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-02 16:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-02 16:30:00', NOW(), NOW());

-- ==================================================
-- Baris 27: hanifah
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7797-93ab60', 50, 333, 17, 17, 
    'hanifah', '2026-05-02', '2026-05-03', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-02 17:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 333, 17, '2026-05-02 17:00:00', '2026-05-02 17:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 333, 17, '2026-05-03 17:00:00', '2026-05-03 17:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-02 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-02 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-02 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-02 17:00:00', NOW(), NOW());

-- ==================================================
-- Baris 28: doni
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1712-763d18', 36, 334, 17, 17, 
    'doni', '2026-05-02', '2026-05-03', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-02 13:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 334, 17, '2026-05-02 13:00:00', '2026-05-02 13:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 334, 17, '2026-05-03 13:00:00', '2026-05-03 13:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-05-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-02 13:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-02 13:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-02 13:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-02 13:00:00', NOW(), NOW());

-- ==================================================
-- Baris 29: putra
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9958-e53e9d', 35, 335, 17, 17, 
    'putra', '2026-05-03', '2026-05-04', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-03 17:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 335, 17, '2026-05-03 17:00:00', '2026-05-03 17:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 335, 17, '2026-05-04 17:00:00', '2026-05-04 17:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (35, '2026-05-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-03 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-03 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-03 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-03 17:00:00', NOW(), NOW());

-- ==================================================
-- Baris 30: putra
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5388-167a26', 35, 335, 17, 17, 
    'putra', '2026-05-03', '2026-05-04', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-03 17:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 335, 17, '2026-05-03 17:00:00', '2026-05-03 17:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 335, 17, '2026-05-04 17:00:00', '2026-05-04 17:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (35, '2026-05-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-03 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-03 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-03 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-03 17:00:00', NOW(), NOW());

-- ==================================================
-- Baris 31: Agil
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7996-3625d6', 32, 336, 17, 17, 
    'Agil', '2026-05-03', '2026-05-04', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-03 14:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 336, 17, '2026-05-03 14:00:00', '2026-05-03 14:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 336, 17, '2026-05-04 14:00:00', '2026-05-04 14:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (32, '2026-05-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-03 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-03 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-03 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-03 14:00:00', NOW(), NOW());

-- ==================================================
-- Baris 32: novi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5091-553680', 36, 337, 17, 17, 
    'novi', '2026-05-03', '2026-05-04', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-03 16:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 337, 17, '2026-05-03 16:00:00', '2026-05-03 16:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 337, 17, '2026-05-04 16:00:00', '2026-05-04 16:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-05-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-03 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-03 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-03 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-03 16:00:00', NOW(), NOW());

-- ==================================================
-- Baris 33: roy
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5054-98342d', 33, 338, 17, 17, 
    'roy', '2026-05-04', '2026-05-05', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-04 17:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 338, 17, '2026-05-04 17:00:00', '2026-05-04 17:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 338, 17, '2026-05-05 17:00:00', '2026-05-05 17:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (33, '2026-05-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-04 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-04 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-04 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-04 17:00:00', NOW(), NOW());

-- ==================================================
-- Baris 34: ilham
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5636-a7b8a4', 30, 126, 17, 17, 
    'ilham', '2026-05-04', '2026-05-05', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-04 15:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 126, 17, '2026-05-04 15:00:00', '2026-05-04 15:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 126, 17, '2026-05-05 15:00:00', '2026-05-05 15:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (30, '2026-05-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-04 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-04 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-04 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-04 15:00:00', NOW(), NOW());

-- ==================================================
-- Baris 35: kayla
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7766-4fdbac', 40, 339, 17, 17, 
    'kayla', '2026-05-04', '2026-05-05', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-04 18:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 339, 17, '2026-05-04 18:00:00', '2026-05-04 18:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 339, 17, '2026-05-05 18:00:00', '2026-05-05 18:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (40, '2026-05-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-04 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-04 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-04 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-04 18:00:00', NOW(), NOW());

-- ==================================================
-- Baris 36: ika
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4897-61a760', 37, 330, 17, 17, 
    'ika', '2026-05-05', '2026-05-06', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-05 21:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 330, 17, '2026-05-05 21:00:00', '2026-05-05 21:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 330, 17, '2026-05-06 21:00:00', '2026-05-06 21:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (37, '2026-05-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-05 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-05 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-05 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-05 21:00:00', NOW(), NOW());

-- ==================================================
-- Baris 37: yunika
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6279-96e4ab', 44, 340, 17, 17, 
    'yunika', '2026-05-05', '2026-05-06', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-05 18:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 340, 17, '2026-05-05 18:00:00', '2026-05-05 18:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 340, 17, '2026-05-06 18:00:00', '2026-05-06 18:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (44, '2026-05-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-05 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-05 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-05 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-05 18:00:00', NOW(), NOW());

-- ==================================================
-- Baris 38: fajar
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3604-44859c', 42, 341, 17, 17, 
    'fajar', '2026-05-05', '2026-05-06', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-05 23:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 341, 17, '2026-05-05 23:00:00', '2026-05-05 23:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 341, 17, '2026-05-06 23:00:00', '2026-05-06 23:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-05 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-05 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-05 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-05 23:00:00', NOW(), NOW());

-- ==================================================
-- Baris 39: hiratsu
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7720-5170b8', 41, 342, 17, 17, 
    'hiratsu', '2026-05-05', '2026-05-06', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-05 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 342, 17, '2026-05-05 20:00:00', '2026-05-05 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 342, 17, '2026-05-06 20:00:00', '2026-05-06 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (41, '2026-05-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-05 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-05 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-05 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-05 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 40: khusnul
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3154-e347e7', 38, 343, 17, 17, 
    'khusnul', '2026-05-05', '2026-05-06', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-05 22:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 343, 17, '2026-05-05 22:00:00', '2026-05-05 22:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 343, 17, '2026-05-06 22:00:00', '2026-05-06 22:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (38, '2026-05-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-05 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-05 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-05 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-05 22:00:00', NOW(), NOW());

-- ==================================================
-- Baris 41: fahrizal/widya
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6931-daf838', 31, 344, 17, 17, 
    'fahrizal/widya', '2026-05-05', '2026-05-06', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-05 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 344, 17, '2026-05-05 20:00:00', '2026-05-05 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 344, 17, '2026-05-06 20:00:00', '2026-05-06 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (31, '2026-05-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-05 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-05 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-05 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-05 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 42: alifiya
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2166-ef9067', 34, 345, 17, 17, 
    'alifiya', '2026-05-05', '2026-05-06', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-05 10:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 345, 17, '2026-05-05 10:00:00', '2026-05-05 10:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 345, 17, '2026-05-06 10:00:00', '2026-05-06 10:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (34, '2026-05-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-05 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-05 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-05 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-05 10:00:00', NOW(), NOW());

-- ==================================================
-- Baris 43: ferry
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8770-c47469', 29, 346, 17, 17, 
    'ferry', '2026-05-05', '2026-05-06', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-05 17:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 346, 17, '2026-05-05 17:00:00', '2026-05-05 17:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 346, 17, '2026-05-06 17:00:00', '2026-05-06 17:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (29, '2026-05-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-05 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-05 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-05 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-05 17:00:00', NOW(), NOW());

-- ==================================================
-- Baris 44: frasa
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7389-53ce50', 32, 347, 17, 17, 
    'frasa', '2026-05-05', '2026-05-06', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-05 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 347, 17, '2026-05-05 19:00:00', '2026-05-05 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 347, 17, '2026-05-06 19:00:00', '2026-05-06 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (32, '2026-05-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-05 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-05 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-05 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-05 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 45: fitri
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2895-c1b0c1', 50, 348, 17, 17, 
    'fitri', '2026-05-05', '2026-05-06', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-05 14:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 348, 17, '2026-05-05 14:00:00', '2026-05-05 14:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 348, 17, '2026-05-06 14:00:00', '2026-05-06 14:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-05 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-05 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-05 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-05 14:00:00', NOW(), NOW());

-- ==================================================
-- Baris 46: fitri
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5560-3fb695', 50, 348, 17, 17, 
    'fitri', '2026-05-05', '2026-05-06', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-05 14:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 348, 17, '2026-05-05 14:00:00', '2026-05-05 14:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 348, 17, '2026-05-06 14:00:00', '2026-05-06 14:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-05 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-05 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-05 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-05 14:00:00', NOW(), NOW());

-- ==================================================
-- Baris 47: fitri
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9836-044652', 50, 348, 17, 17, 
    'fitri', '2026-05-06', '2026-05-07', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-06 14:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 348, 17, '2026-05-06 14:00:00', '2026-05-06 14:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 348, 17, '2026-05-07 14:00:00', '2026-05-07 14:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-06 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-06 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-06 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-06 14:00:00', NOW(), NOW());

-- ==================================================
-- Baris 48: kayla
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6897-9180db', 36, 339, 17, 17, 
    'kayla', '2026-05-06', '2026-05-07', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-06 18:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 339, 17, '2026-05-06 18:00:00', '2026-05-06 18:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 339, 17, '2026-05-07 18:00:00', '2026-05-07 18:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-05-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-06 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-06 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-06 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-06 18:00:00', NOW(), NOW());

-- ==================================================
-- Baris 49: hani
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8477-07cb4c', 34, 291, 17, 17, 
    'hani', '2026-05-06', '2026-05-07', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-06 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 291, 17, '2026-05-06 19:00:00', '2026-05-06 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 291, 17, '2026-05-07 19:00:00', '2026-05-07 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (34, '2026-05-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-06 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-06 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-06 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-06 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 50: hani
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8730-4bc974', 34, 291, 17, 17, 
    'hani', '2026-05-06', '2026-05-07', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-06 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 291, 17, '2026-05-06 19:00:00', '2026-05-06 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 291, 17, '2026-05-07 19:00:00', '2026-05-07 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (34, '2026-05-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-06 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-06 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-06 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-06 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 51: hani
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1161-f57414', 34, 291, 17, 17, 
    'hani', '2026-05-06', '2026-05-07', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-06 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 291, 17, '2026-05-06 19:00:00', '2026-05-06 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 291, 17, '2026-05-07 19:00:00', '2026-05-07 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (34, '2026-05-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-06 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-06 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-06 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-06 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 52: ali
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2984-1ce5b0', 32, 349, 17, 17, 
    'ali', '2026-05-06', '2026-05-07', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-06 02:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 349, 17, '2026-05-06 02:30:00', '2026-05-06 02:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 349, 17, '2026-05-07 02:30:00', '2026-05-07 02:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (32, '2026-05-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-06 02:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-06 02:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-06 02:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-06 02:30:00', NOW(), NOW());

-- ==================================================
-- Baris 53: fahrul
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8836-4a3a57', 33, 15, 17, 17, 
    'fahrul', '2026-05-06', '2026-05-07', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-06 08:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 15, 17, '2026-05-06 08:00:00', '2026-05-06 08:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 15, 17, '2026-05-07 17:00:00', '2026-05-07 17:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (33, '2026-05-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-06 08:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-06 08:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-06 08:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-06 08:00:00', NOW(), NOW());

-- ==================================================
-- Baris 54: salsabila
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9767-c8e8d9', 29, 350, 17, 17, 
    'salsabila', '2026-05-06', '2026-05-07', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-06 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 350, 17, '2026-05-06 20:00:00', '2026-05-06 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 350, 17, '2026-05-07 20:00:00', '2026-05-07 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (29, '2026-05-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-06 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-06 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-06 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-06 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 55: salsabila
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7433-db69eb', 29, 350, 17, 17, 
    'salsabila', '2026-05-07', '2026-05-08', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-07 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 350, 17, '2026-05-07 20:00:00', '2026-05-07 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 350, 17, '2026-05-08 20:00:00', '2026-05-08 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (29, '2026-05-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-07 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-07 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-07 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-07 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 56: kayla ex
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3487-c091be', 36, 339, 17, 17, 
    'kayla ex', '2026-05-07', '2026-05-08', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-07 18:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 339, 17, '2026-05-07 18:00:00', '2026-05-07 18:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 339, 17, '2026-05-08 18:00:00', '2026-05-08 18:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-05-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-07 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-07 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-07 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-07 18:00:00', NOW(), NOW());

-- ==================================================
-- Baris 57: theo
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7906-f945c4', 28, 351, 17, 17, 
    'theo', '2026-05-07', '2026-05-08', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-07 14:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 351, 17, '2026-05-07 14:00:00', '2026-05-07 14:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 351, 17, '2026-05-08 14:00:00', '2026-05-08 14:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (28, '2026-05-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-07 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-07 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-07 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-07 14:00:00', NOW(), NOW());

-- ==================================================
-- Baris 58: rangga
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1233-a92d68', 44, 352, 17, 17, 
    'rangga', '2026-05-07', '2026-05-08', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-07 21:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 352, 17, '2026-05-07 21:30:00', '2026-05-07 21:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 352, 17, '2026-05-08 21:30:00', '2026-05-08 21:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (44, '2026-05-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-07 21:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-07 21:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-07 21:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-07 21:30:00', NOW(), NOW());

-- ==================================================
-- Baris 59: cindy
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4081-0791bf', 33, 353, 17, 17, 
    'cindy', '2026-05-07', '2026-05-08', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-07 09:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 353, 17, '2026-05-07 09:00:00', '2026-05-07 09:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 353, 17, '2026-05-08 09:00:00', '2026-05-08 09:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (33, '2026-05-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-07 09:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-07 09:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-07 09:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-07 09:00:00', NOW(), NOW());

-- ==================================================
-- Baris 60: bama
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7958-52cf8b', 32, 354, 17, 17, 
    'bama', '2026-05-07', '2026-05-08', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-07 12:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 354, 17, '2026-05-07 12:00:00', '2026-05-07 12:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 354, 17, '2026-05-08 12:00:00', '2026-05-08 12:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (32, '2026-05-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-07 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-07 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-07 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-07 12:00:00', NOW(), NOW());

-- ==================================================
-- Baris 61: zira
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1766-fa118e', 51, 355, 17, 17, 
    'zira', '2026-05-07', '2026-05-08', 'daily', 1, 1, 
    'checked_out', 450000, 450000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 450000, 'IDR', 'full', '2026-05-07 17:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 355, 17, '2026-05-07 17:00:00', '2026-05-07 17:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 355, 17, '2026-05-08 17:00:00', '2026-05-08 17:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (51, '2026-05-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-07 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-07 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-07 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-07 17:00:00', NOW(), NOW());

-- ==================================================
-- Baris 62: cailah/sun
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3216-8aa4b5', 25, 356, 17, 17, 
    'cailah/sun', '2026-05-07', '2026-05-08', 'daily', 1, 1, 
    'checked_out', 725000, 725000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 725000, 'IDR', 'full', '2026-05-07 17:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 356, 17, '2026-05-07 17:00:00', '2026-05-07 17:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 356, 17, '2026-05-08 17:00:00', '2026-05-08 17:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (25, '2026-05-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-07 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-07 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-07 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-07 17:00:00', NOW(), NOW());

-- ==================================================
-- Baris 63: dava/neny
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8084-713931', 10, 357, 17, 17, 
    'dava/neny', '2026-05-08', '2026-05-09', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-08 23:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 357, 17, '2026-05-08 23:30:00', '2026-05-08 23:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 357, 17, '2026-05-09 23:30:00', '2026-05-09 23:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (10, '2026-05-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-08 23:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-08 23:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-08 23:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-08 23:30:00', NOW(), NOW());

-- ==================================================
-- Baris 64: dava/neny
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5430-488f26', 10, 357, 17, 17, 
    'dava/neny', '2026-05-08', '2026-05-09', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-08 23:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 357, 17, '2026-05-08 23:30:00', '2026-05-08 23:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 357, 17, '2026-05-09 23:30:00', '2026-05-09 23:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (10, '2026-05-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-08 23:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-08 23:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-08 23:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-08 23:30:00', NOW(), NOW());

-- ==================================================
-- Baris 65: dava/neny
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7192-f8090c', 10, 357, 17, 17, 
    'dava/neny', '2026-05-09', '2026-05-10', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-09 23:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 357, 17, '2026-05-09 23:30:00', '2026-05-09 23:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 357, 17, '2026-05-10 23:30:00', '2026-05-10 23:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (10, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-09 23:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-09 23:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-09 23:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-09 23:30:00', NOW(), NOW());

-- ==================================================
-- Baris 66: faris
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1024-c7bf5e', 42, 292, 17, 17, 
    'faris', '2026-05-09', '2026-05-10', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-09 09:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 292, 17, '2026-05-09 09:00:00', '2026-05-09 09:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 292, 17, '2026-05-10 19:00:00', '2026-05-10 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-09 09:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-09 09:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-09 09:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-09 09:00:00', NOW(), NOW());

-- ==================================================
-- Baris 67: naura
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4310-61569c', 32, 358, 17, 17, 
    'naura', '2026-05-09', '2026-05-10', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 358, 17, '2026-05-09 15:00:00', '2026-05-09 15:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 358, 17, '2026-05-10 15:00:00', '2026-05-10 15:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (32, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());

-- ==================================================
-- Baris 68: ubay
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6008-3ba313', 30, 359, 17, 17, 
    'ubay', '2026-05-09', '2026-05-10', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-09 17:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 359, 17, '2026-05-09 17:00:00', '2026-05-09 17:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 359, 17, '2026-05-10 17:00:00', '2026-05-10 17:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (30, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-09 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-09 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-09 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-09 17:00:00', NOW(), NOW());

-- ==================================================
-- Baris 69: zidan
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1525-74dd28', 36, 36, 17, 17, 
    'zidan', '2026-05-09', '2026-05-10', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-09 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 36, 17, '2026-05-09 20:00:00', '2026-05-09 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 36, 17, '2026-05-10 20:00:00', '2026-05-10 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-09 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-09 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-09 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-09 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 70: zidan
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5745-129cb0', 37, 36, 17, 17, 
    'zidan', '2026-05-09', '2026-05-10', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-09 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 36, 17, '2026-05-09 20:00:00', '2026-05-09 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 36, 17, '2026-05-10 20:00:00', '2026-05-10 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (37, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-09 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-09 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-09 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-09 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 71: jinan/syla
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6840-d8753a', 33, 360, 17, 17, 
    'jinan/syla', '2026-05-09', '2026-05-10', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-09 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 360, 17, '2026-05-09 20:00:00', '2026-05-09 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 360, 17, '2026-05-10 20:00:00', '2026-05-10 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (33, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-09 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-09 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-09 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-09 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 72: elya
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2951-97573f', 21, 361, 17, 17, 
    'elya', '2026-05-09', '2026-05-10', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 361, 17, '2026-05-09 15:00:00', '2026-05-09 15:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 361, 17, '2026-05-10 15:00:00', '2026-05-10 15:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (21, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());

-- ==================================================
-- Baris 73: nata
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1589-4ccf98', 23, 362, 17, 17, 
    'nata', '2026-05-09', '2026-05-10', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-09 12:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 362, 17, '2026-05-09 12:00:00', '2026-05-09 12:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 362, 17, '2026-05-10 12:00:00', '2026-05-10 12:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (23, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-09 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-09 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-09 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-09 12:00:00', NOW(), NOW());

-- ==================================================
-- Baris 74: rafi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7679-0f3127', 50, 47, 17, 17, 
    'rafi', '2026-05-09', '2026-05-10', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-09 12:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 47, 17, '2026-05-09 12:00:00', '2026-05-09 12:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 47, 17, '2026-05-10 19:30:00', '2026-05-10 19:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-09 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-09 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-09 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-09 12:00:00', NOW(), NOW());

-- ==================================================
-- Baris 75: argatya
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2867-096ccc', 46, 363, 17, 17, 
    'argatya', '2026-05-09', '2026-05-10', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 363, 17, '2026-05-09 15:00:00', '2026-05-09 15:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 363, 17, '2026-05-10 15:00:00', '2026-05-10 15:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (46, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());

-- ==================================================
-- Baris 76: silvi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4023-ae0252', 22, 364, 17, 17, 
    'silvi', '2026-05-09', '2026-05-10', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 364, 17, '2026-05-09 15:00:00', '2026-05-09 15:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 364, 17, '2026-05-10 15:00:00', '2026-05-10 15:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (22, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());

-- ==================================================
-- Baris 77: fidia
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7178-04f2f4', 44, 365, 17, 17, 
    'fidia', '2026-05-09', '2026-05-10', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 365, 17, '2026-05-09 15:00:00', '2026-05-09 15:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 365, 17, '2026-05-10 15:00:00', '2026-05-10 15:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (44, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-09 15:00:00', NOW(), NOW());

-- ==================================================
-- Baris 78: fitri
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4673-6b906d', 33, 348, 17, 17, 
    'fitri', '2026-05-09', '2026-05-10', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-09 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 348, 17, '2026-05-09 19:00:00', '2026-05-09 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 348, 17, '2026-05-10 19:00:00', '2026-05-10 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (33, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-09 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-09 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-09 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-09 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 79: rizal
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6585-9673f2', 32, 366, 17, 17, 
    'rizal', '2026-05-09', '2026-05-10', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-09 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 366, 17, '2026-05-09 20:00:00', '2026-05-09 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 366, 17, '2026-05-10 20:00:00', '2026-05-10 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (32, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-09 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-09 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-09 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-09 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 80: yuda
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9335-601309', 27, 367, 17, 17, 
    'yuda', '2026-05-10', '2026-05-11', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-10 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 367, 17, '2026-05-10 20:00:00', '2026-05-10 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 367, 17, '2026-05-11 20:00:00', '2026-05-11 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (27, '2026-05-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-10 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-10 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-10 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-10 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 81: fredella
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8504-747c67', 47, 368, 17, 17, 
    'fredella', '2026-05-10', '2026-05-11', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-10 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 368, 17, '2026-05-10 20:00:00', '2026-05-10 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 368, 17, '2026-05-11 20:00:00', '2026-05-11 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-05-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-10 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-10 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-10 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-10 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 82: verina
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6501-90acce', 28, 369, 17, 17, 
    'verina', '2026-05-10', '2026-05-11', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-10 20:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 369, 17, '2026-05-10 20:30:00', '2026-05-10 20:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 369, 17, '2026-05-11 20:30:00', '2026-05-11 20:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (28, '2026-05-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-10 20:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-10 20:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-10 20:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-10 20:30:00', NOW(), NOW());

-- ==================================================
-- Baris 83: dafa
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8185-cd71bc', 29, 370, 17, 17, 
    'dafa', '2026-05-10', '2026-05-11', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-10 21:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 370, 17, '2026-05-10 21:00:00', '2026-05-10 21:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 370, 17, '2026-05-11 21:00:00', '2026-05-11 21:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (29, '2026-05-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-10 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-10 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-10 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-10 21:00:00', NOW(), NOW());

-- ==================================================
-- Baris 84: fitriyani
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8235-cdb46b', 25, 371, 17, 17, 
    'fitriyani', '2026-05-10', '2026-05-11', 'daily', 1, 1, 
    'checked_out', 725000, 725000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 725000, 'IDR', 'full', '2026-05-10 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 371, 17, '2026-05-10 20:00:00', '2026-05-10 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 371, 17, '2026-05-11 20:00:00', '2026-05-11 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (25, '2026-05-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-10 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-10 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-10 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-10 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 86: haikal
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9851-cd96e5', 36, 372, 17, 17, 
    'haikal', '2026-05-10', '2026-05-11', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-10 22:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 372, 17, '2026-05-10 22:00:00', '2026-05-10 22:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 372, 17, '2026-05-11 14:00:00', '2026-05-11 14:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-05-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-10 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-10 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-10 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-10 22:00:00', NOW(), NOW());

-- ==================================================
-- Baris 87: erdian
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4291-39f061', 15, 373, 17, 17, 
    'erdian', '2026-05-10', '2026-05-11', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-10 23:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 373, 17, '2026-05-10 23:30:00', '2026-05-10 23:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 373, 17, '2026-05-11 23:30:00', '2026-05-11 23:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (15, '2026-05-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-10 23:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-10 23:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-10 23:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-10 23:30:00', NOW(), NOW());

-- ==================================================
-- Baris 88: yesa
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9909-763af7', 50, 374, 17, 17, 
    'yesa', '2026-05-11', '2026-05-12', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-11 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 374, 17, '2026-05-11 00:00:00', '2026-05-11 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 374, 17, '2026-05-12 00:00:00', '2026-05-12 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-11 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-11 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-11 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-11 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 89: nicholas
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3240-0b0ef0', 10, 375, 17, 17, 
    'nicholas', '2026-05-11', '2026-05-12', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-11 01:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 375, 17, '2026-05-11 01:00:00', '2026-05-11 01:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 375, 17, '2026-05-12 01:00:00', '2026-05-12 01:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (10, '2026-05-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-11 01:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-11 01:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-11 01:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-11 01:00:00', NOW(), NOW());

-- ==================================================
-- Baris 90: roy
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9028-d3da25', 30, 338, 17, 17, 
    'roy', '2026-05-11', '2026-05-12', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-11 05:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 338, 17, '2026-05-11 05:00:00', '2026-05-11 05:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 338, 17, '2026-05-12 05:00:00', '2026-05-12 05:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (30, '2026-05-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-11 05:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-11 05:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-11 05:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-11 05:00:00', NOW(), NOW());

-- ==================================================
-- Baris 91: dian
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8140-40ffbb', 45, 376, 17, 17, 
    'dian', '2026-05-11', '2026-05-12', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-11 10:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 376, 17, '2026-05-11 10:00:00', '2026-05-11 10:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 376, 17, '2026-05-12 10:00:00', '2026-05-12 10:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-05-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-11 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-11 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-11 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-11 10:00:00', NOW(), NOW());

-- ==================================================
-- Baris 92: verina ex
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8862-79be66', 28, 369, 17, 17, 
    'verina ex', '2026-05-11', '2026-05-12', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-11 20:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 369, 17, '2026-05-11 20:30:00', '2026-05-11 20:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 369, 17, '2026-05-12 20:30:00', '2026-05-12 20:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (28, '2026-05-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-11 20:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-11 20:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-11 20:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-11 20:30:00', NOW(), NOW());

-- ==================================================
-- Baris 93: dinda
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6192-9e82e4', 36, 6, 17, 17, 
    'dinda', '2026-05-12', '2026-05-13', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-12 17:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 6, 17, '2026-05-12 17:00:00', '2026-05-12 17:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 6, 17, '2026-05-13 17:00:00', '2026-05-13 17:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-05-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-12 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-12 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-12 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-12 17:00:00', NOW(), NOW());

-- ==================================================
-- Baris 94: brilliant
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5240-5e5acb', 44, 377, 17, 17, 
    'brilliant', '2026-05-12', '2026-05-13', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-12 23:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 377, 17, '2026-05-12 23:00:00', '2026-05-12 23:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 377, 17, '2026-05-13 23:00:00', '2026-05-13 23:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (44, '2026-05-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-12 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-12 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-12 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-12 23:00:00', NOW(), NOW());

-- ==================================================
-- Baris 95: beyes
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5289-0e496c', 50, 277, 17, 17, 
    'beyes', '2026-05-12', '2026-05-13', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-12 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 277, 17, '2026-05-12 00:00:00', '2026-05-12 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 277, 17, '2026-05-13 00:00:00', '2026-05-13 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-12 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-12 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-12 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-12 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 96: rizki
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2475-02a8bd', 29, 378, 17, 17, 
    'rizki', '2026-05-12', '2026-05-13', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-12 07:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 378, 17, '2026-05-12 07:00:00', '2026-05-12 07:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 378, 17, '2026-05-13 07:00:00', '2026-05-13 07:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (29, '2026-05-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-12 07:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-12 07:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-12 07:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-12 07:00:00', NOW(), NOW());

-- ==================================================
-- Baris 97: chika
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7383-15b595', 30, 287, 17, 17, 
    'chika', '2026-05-12', '2026-05-13', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-12 10:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 287, 17, '2026-05-12 10:00:00', '2026-05-12 10:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 287, 17, '2026-05-13 10:00:00', '2026-05-13 10:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (30, '2026-05-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-12 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-12 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-12 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-12 10:00:00', NOW(), NOW());

-- ==================================================
-- Baris 98: manji
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6091-6f03d3', 32, 379, 17, 17, 
    'manji', '2026-05-12', '2026-05-13', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-12 18:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 379, 17, '2026-05-12 18:00:00', '2026-05-12 18:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 379, 17, '2026-05-13 18:00:00', '2026-05-13 18:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (32, '2026-05-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-12 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-12 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-12 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-12 18:00:00', NOW(), NOW());

-- ==================================================
-- Baris 99: yahya
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9158-87b633', 10, 380, 17, 17, 
    'yahya', '2026-05-13', '2026-05-14', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-13 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 380, 17, '2026-05-13 20:00:00', '2026-05-13 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 380, 17, '2026-05-14 20:00:00', '2026-05-14 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (10, '2026-05-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-13 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-13 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-13 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-13 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 100: beyes ex
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1313-fd521d', 50, 381, 17, 17, 
    'beyes ex', '2026-05-13', '2026-05-14', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-13 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 381, 17, '2026-05-13 00:00:00', '2026-05-13 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 381, 17, '2026-05-14 00:00:00', '2026-05-14 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-13 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-13 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-13 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-13 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 101: yoga
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5028-d518df', 36, 382, 17, 17, 
    'yoga', '2026-05-13', '2026-05-14', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-13 10:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 382, 17, '2026-05-13 10:00:00', '2026-05-13 10:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 382, 17, '2026-05-14 10:00:00', '2026-05-14 10:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-05-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-13 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-13 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-13 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-13 10:00:00', NOW(), NOW());

-- ==================================================
-- Baris 102: erwin
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1270-887ec9', 40, 383, 17, 17, 
    'erwin', '2026-05-13', '2026-05-14', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-13 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 383, 17, '2026-05-13 00:00:00', '2026-05-13 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 383, 17, '2026-05-14 00:00:00', '2026-05-14 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (40, '2026-05-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-13 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-13 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-13 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-13 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 103: rian
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2878-b8cd0a', 47, 123, 17, 17, 
    'rian', '2026-05-13', '2026-05-14', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-13 22:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 123, 17, '2026-05-13 22:00:00', '2026-05-13 22:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 123, 17, '2026-05-14 22:00:00', '2026-05-14 22:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-05-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-13 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-13 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-13 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-13 22:00:00', NOW(), NOW());

-- ==================================================
-- Baris 104: iqbal
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1713-165105', 30, 120, 17, 17, 
    'iqbal', '2026-05-13', '2026-05-14', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-13 23:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 120, 17, '2026-05-13 23:00:00', '2026-05-13 23:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 120, 17, '2026-05-14 23:00:00', '2026-05-14 23:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (30, '2026-05-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-13 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-13 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-13 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-13 23:00:00', NOW(), NOW());

-- ==================================================
-- Baris 105: yahezqiel
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2188-8c6c23', 43, 384, 17, 17, 
    'yahezqiel', '2026-05-13', '2026-05-14', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-13 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 384, 17, '2026-05-13 20:00:00', '2026-05-13 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 384, 17, '2026-05-14 20:00:00', '2026-05-14 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (43, '2026-05-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-13 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-13 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-13 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-13 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 106: yoga ex
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2370-355eb7', 36, 382, 17, 17, 
    'yoga ex', '2026-05-13', '2026-05-14', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-13 10:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 382, 17, '2026-05-13 10:00:00', '2026-05-13 10:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 382, 17, '2026-05-14 10:00:00', '2026-05-14 10:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-05-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-13 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-13 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-13 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-13 10:00:00', NOW(), NOW());

-- ==================================================
-- Baris 107: wahyu
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5657-9e8c59', 37, 385, 17, 17, 
    'wahyu', '2026-05-13', '2026-05-14', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-13 11:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 385, 17, '2026-05-13 11:00:00', '2026-05-13 11:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 385, 17, '2026-05-14 11:00:00', '2026-05-14 11:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (37, '2026-05-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-13 11:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-13 11:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-13 11:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-13 11:00:00', NOW(), NOW());

-- ==================================================
-- Baris 108: andini
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9036-0a1332', 51, 386, 17, 17, 
    'andini', '2026-05-13', '2026-05-14', 'daily', 1, 1, 
    'checked_out', 450000, 450000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 450000, 'IDR', 'full', '2026-05-13 12:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 386, 17, '2026-05-13 12:00:00', '2026-05-13 12:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 386, 17, '2026-05-14 12:00:00', '2026-05-14 12:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (51, '2026-05-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-13 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-13 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-13 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-13 12:00:00', NOW(), NOW());

-- ==================================================
-- Baris 109: angel
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3665-d43810', 10, 387, 17, 17, 
    'angel', '2026-05-13', '2026-05-14', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-13 13:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 387, 17, '2026-05-13 13:00:00', '2026-05-13 13:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 387, 17, '2026-05-14 13:00:00', '2026-05-14 13:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (10, '2026-05-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-13 13:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-13 13:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-13 13:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-13 13:00:00', NOW(), NOW());

-- ==================================================
-- Baris 110: daffa
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6485-6c54fd', 21, 122, 17, 17, 
    'daffa', '2026-05-14', '2026-05-15', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-14 17:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 122, 17, '2026-05-14 17:00:00', '2026-05-14 17:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 122, 17, '2026-05-15 17:00:00', '2026-05-15 17:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (21, '2026-05-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-14 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-14 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-14 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-14 17:00:00', NOW(), NOW());

-- ==================================================
-- Baris 111: frasa
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2023-d306ba', 46, 347, 17, 17, 
    'frasa', '2026-05-14', '2026-05-16', 'daily', 1, 2, 
    'checked_out', 500000, 500000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 500000, 'IDR', 'full', '2026-05-14 17:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 347, 17, '2026-05-14 17:00:00', '2026-05-14 17:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 347, 17, '2026-05-16 17:00:00', '2026-05-16 17:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (46, '2026-05-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (46, '2026-05-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-14 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-14 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-14 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-14 17:00:00', NOW(), NOW());

-- ==================================================
-- Baris 112: roy
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1998-40a9af', 29, 338, 17, 17, 
    'roy', '2026-05-14', '2026-05-15', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-14 18:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 338, 17, '2026-05-14 18:00:00', '2026-05-14 18:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 338, 17, '2026-05-15 18:00:00', '2026-05-15 18:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (29, '2026-05-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-14 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-14 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-14 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-14 18:00:00', NOW(), NOW());

-- ==================================================
-- Baris 113: dea
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2772-9b1317', 33, 388, 17, 17, 
    'dea', '2026-05-14', '2026-05-15', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-14 21:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 388, 17, '2026-05-14 21:00:00', '2026-05-14 21:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 388, 17, '2026-05-15 21:00:00', '2026-05-15 21:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (33, '2026-05-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-14 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-14 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-14 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-14 21:00:00', NOW(), NOW());

-- ==================================================
-- Baris 114: bukhori
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6962-cd6890', 32, 389, 17, 17, 
    'bukhori', '2026-05-14', '2026-05-15', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-14 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 389, 17, '2026-05-14 20:00:00', '2026-05-14 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 389, 17, '2026-05-15 20:00:00', '2026-05-15 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (32, '2026-05-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-14 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-14 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-14 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-14 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 115: angeline
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5075-8aa70c', 28, 390, 17, 17, 
    'angeline', '2026-05-14', '2026-05-15', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-14 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 390, 17, '2026-05-14 19:00:00', '2026-05-14 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 390, 17, '2026-05-15 19:00:00', '2026-05-15 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (28, '2026-05-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-14 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-14 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-14 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-14 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 116: rhamadhan
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9282-61e360', 50, 391, 17, 17, 
    'rhamadhan', '2026-05-14', '2026-05-15', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-14 23:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 391, 17, '2026-05-14 23:00:00', '2026-05-14 23:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 391, 17, '2026-05-15 23:00:00', '2026-05-15 23:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-14 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-14 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-14 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-14 23:00:00', NOW(), NOW());

-- ==================================================
-- Baris 117: krisna
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4478-887086', 40, 392, 17, 17, 
    'krisna', '2026-05-14', '2026-05-16', 'daily', 1, 2, 
    'checked_out', 450000, 450000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 450000, 'IDR', 'full', '2026-05-14 10:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 392, 17, '2026-05-14 10:00:00', '2026-05-14 10:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 392, 17, '2026-05-16 10:00:00', '2026-05-16 10:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (40, '2026-05-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (40, '2026-05-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-14 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-14 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-14 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-14 10:00:00', NOW(), NOW());

-- ==================================================
-- Baris 118: ivon
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3138-c09db1', 37, 393, 17, 17, 
    'ivon', '2026-05-14', '2026-05-15', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-14 10:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 393, 17, '2026-05-14 10:00:00', '2026-05-14 10:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 393, 17, '2026-05-15 20:00:00', '2026-05-15 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (37, '2026-05-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-14 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-14 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-14 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-14 10:00:00', NOW(), NOW());

-- ==================================================
-- Baris 119: dea ex
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5852-3d0e69', 33, 394, 17, 17, 
    'dea ex', '2026-05-15', '2026-05-16', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-15 21:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 394, 17, '2026-05-15 21:00:00', '2026-05-15 21:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 394, 17, '2026-05-16 21:00:00', '2026-05-16 21:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (33, '2026-05-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-15 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-15 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-15 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-15 21:00:00', NOW(), NOW());

-- ==================================================
-- Baris 120: bayu
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2851-5e4bdf', 36, 395, 17, 17, 
    'bayu', '2026-05-15', '2026-05-16', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-15 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 395, 17, '2026-05-15 19:00:00', '2026-05-15 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 395, 17, '2026-05-16 19:00:00', '2026-05-16 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-05-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-15 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-15 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-15 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-15 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 121: fauzi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9793-7e8a58', 15, 396, 17, 17, 
    'fauzi', '2026-05-15', '2026-05-16', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-15 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 396, 17, '2026-05-15 19:00:00', '2026-05-15 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 396, 17, '2026-05-16 19:00:00', '2026-05-16 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (15, '2026-05-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-15 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-15 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-15 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-15 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 122: ryan
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4236-f76620', 44, 289, 17, 17, 
    'ryan', '2026-05-15', '2026-05-16', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-15 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 289, 17, '2026-05-15 19:00:00', '2026-05-15 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 289, 17, '2026-05-16 19:00:00', '2026-05-16 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (44, '2026-05-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-15 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-15 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-15 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-15 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 123: atika
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4117-f7aef1', 51, 397, 17, 17, 
    'atika', '2026-05-15', '2026-05-16', 'daily', 1, 1, 
    'checked_out', 450000, 450000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 450000, 'IDR', 'full', '2026-05-15 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 397, 17, '2026-05-15 20:00:00', '2026-05-15 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 397, 17, '2026-05-16 20:00:00', '2026-05-16 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (51, '2026-05-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-15 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-15 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-15 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-15 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 124: adela
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7209-8e6279', 27, 398, 17, 17, 
    'adela', '2026-05-15', '2026-05-16', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-15 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 398, 17, '2026-05-15 19:00:00', '2026-05-15 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 398, 17, '2026-05-16 19:00:00', '2026-05-16 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (27, '2026-05-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-15 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-15 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-15 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-15 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 125: rifki
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9962-52ca29', 35, 399, 17, 17, 
    'rifki', '2026-05-15', '2026-05-16', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-15 12:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 399, 17, '2026-05-15 12:00:00', '2026-05-15 12:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 399, 17, '2026-05-16 12:00:00', '2026-05-16 12:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (35, '2026-05-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-15 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-15 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-15 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-15 12:00:00', NOW(), NOW());

-- ==================================================
-- Baris 126: frasa ex
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8612-56e97a', 46, 400, 17, 17, 
    'frasa ex', '2026-05-15', '2026-05-16', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-15 17:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 400, 17, '2026-05-15 17:00:00', '2026-05-15 17:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 400, 17, '2026-05-16 17:00:00', '2026-05-16 17:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (46, '2026-05-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-15 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-15 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-15 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-15 17:00:00', NOW(), NOW());

-- ==================================================
-- Baris 127: dinda
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7781-fcd73a', 32, 6, 17, 17, 
    'dinda', '2026-05-15', '2026-05-16', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-15 15:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 6, 17, '2026-05-15 15:00:00', '2026-05-15 15:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 6, 17, '2026-05-16 15:00:00', '2026-05-16 15:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (32, '2026-05-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-15 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-15 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-15 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-15 15:00:00', NOW(), NOW());

-- ==================================================
-- Baris 128: ni komang
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6410-f2face', 45, 401, 17, 17, 
    'ni komang', '2026-05-16', '2026-05-17', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-16 16:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 401, 17, '2026-05-16 16:30:00', '2026-05-16 16:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 401, 17, '2026-05-17 16:30:00', '2026-05-17 16:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-05-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-16 16:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-16 16:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-16 16:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-16 16:30:00', NOW(), NOW());

-- ==================================================
-- Baris 129: gandi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7932-44136e', 50, 402, 17, 17, 
    'gandi', '2026-05-16', '2026-05-17', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-16 18:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 402, 17, '2026-05-16 18:00:00', '2026-05-16 18:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 402, 17, '2026-05-17 18:00:00', '2026-05-17 18:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-16 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-16 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-16 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-16 18:00:00', NOW(), NOW());

-- ==================================================
-- Baris 130: ibra
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6213-481ab2', 25, 403, 17, 17, 
    'ibra', '2026-05-16', '2026-05-17', 'daily', 1, 1, 
    'checked_out', 725000, 725000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 725000, 'IDR', 'full', '2026-05-16 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 403, 17, '2026-05-16 19:00:00', '2026-05-16 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 403, 17, '2026-05-17 19:00:00', '2026-05-17 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (25, '2026-05-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-16 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-16 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-16 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-16 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 131: okta
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6086-6e2d0b', 31, 274, 17, 17, 
    'okta', '2026-05-16', '2026-05-17', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-16 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 274, 17, '2026-05-16 20:00:00', '2026-05-16 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 274, 17, '2026-05-17 20:00:00', '2026-05-17 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (31, '2026-05-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-16 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-16 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-16 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-16 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 132: arjuna
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1796-8c07d0', 29, 404, 17, 17, 
    'arjuna', '2026-05-16', '2026-05-17', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-16 08:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 404, 17, '2026-05-16 08:00:00', '2026-05-16 08:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 404, 17, '2026-05-17 16:00:00', '2026-05-17 16:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (29, '2026-05-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-16 08:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-16 08:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-16 08:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-16 08:00:00', NOW(), NOW());

-- ==================================================
-- Baris 133: frasa ex
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2715-43b320', 47, 400, 17, 17, 
    'frasa ex', '2026-05-16', '2026-05-17', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-16 17:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 400, 17, '2026-05-16 17:00:00', '2026-05-16 17:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 400, 17, '2026-05-17 17:00:00', '2026-05-17 17:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-05-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-16 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-16 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-16 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-16 17:00:00', NOW(), NOW());

-- ==================================================
-- Baris 134: fikri
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3084-735666', 33, 280, 17, 17, 
    'fikri', '2026-05-16', '2026-05-17', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-16 16:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 280, 17, '2026-05-16 16:00:00', '2026-05-16 16:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 280, 17, '2026-05-17 16:00:00', '2026-05-17 16:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (33, '2026-05-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-16 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-16 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-16 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-16 16:00:00', NOW(), NOW());

-- ==================================================
-- Baris 135: andriyan
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8570-017d40', 30, 405, 17, 17, 
    'andriyan', '2026-05-16', '2026-05-17', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-16 16:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 405, 17, '2026-05-16 16:00:00', '2026-05-16 16:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 405, 17, '2026-05-17 16:00:00', '2026-05-17 16:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (30, '2026-05-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-16 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-16 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-16 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-16 16:00:00', NOW(), NOW());

-- ==================================================
-- Baris 136: george
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6279-aea453', 28, 306, 17, 17, 
    'george', '2026-05-18', '2026-05-19', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-18 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 306, 17, '2026-05-18 19:00:00', '2026-05-18 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 306, 17, '2026-05-19 19:00:00', '2026-05-19 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (28, '2026-05-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-18 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-18 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-18 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-18 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 137: rico
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8264-0e7c23', 32, 406, 17, 17, 
    'rico', '2026-05-19', '2026-05-20', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-19 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 406, 17, '2026-05-19 20:00:00', '2026-05-19 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 406, 17, '2026-05-20 20:00:00', '2026-05-20 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (32, '2026-05-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-19 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-19 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-19 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-19 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 138: beyes
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3256-dc2df7', 31, 277, 17, 17, 
    'beyes', '2026-05-19', '2026-05-20', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-19 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 277, 17, '2026-05-19 00:00:00', '2026-05-19 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 277, 17, '2026-05-20 00:00:00', '2026-05-20 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (31, '2026-05-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-19 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-19 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-19 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-19 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 139: gandi ex
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4294-3acaad', 50, 402, 17, 17, 
    'gandi ex', '2026-05-20', '2026-05-21', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-20 18:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 402, 17, '2026-05-20 18:00:00', '2026-05-20 18:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 402, 17, '2026-05-21 18:00:00', '2026-05-21 18:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (50, '2026-05-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-20 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-20 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-20 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-20 18:00:00', NOW(), NOW());

-- ==================================================
-- Baris 140: rona
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2438-518f42', 46, 407, 17, 17, 
    'rona', '2026-05-20', '2026-05-23', 'daily', 1, 3, 
    'checked_out', 750000, 750000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 750000, 'IDR', 'full', '2026-05-20 16:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 407, 17, '2026-05-20 16:00:00', '2026-05-20 16:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 407, 17, '2026-05-23 16:00:00', '2026-05-23 16:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (46, '2026-05-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (46, '2026-05-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (46, '2026-05-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-20 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-20 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-20 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-20 16:00:00', NOW(), NOW());

-- ==================================================
-- Baris 141: zidan
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5034-35e2f1', 31, 36, 17, 17, 
    'zidan', '2026-05-21', '2026-05-22', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-21 11:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 36, 17, '2026-05-21 11:30:00', '2026-05-21 11:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 36, 17, '2026-05-22 20:00:00', '2026-05-22 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (31, '2026-05-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-21 11:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-21 11:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-21 11:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-21 11:30:00', NOW(), NOW());

-- ==================================================
-- Baris 142: abdullah
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2467-79fe6f', 22, 408, 17, 17, 
    'abdullah', '2026-05-21', '2026-05-22', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-21 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 408, 17, '2026-05-21 00:00:00', '2026-05-21 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 408, 17, '2026-05-22 00:00:00', '2026-05-22 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (22, '2026-05-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-21 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-21 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-21 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-21 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 143: hasbi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4272-81582e', 42, 409, 17, 17, 
    'hasbi', '2026-05-21', '2026-05-22', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-21 10:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 409, 17, '2026-05-21 10:00:00', '2026-05-21 10:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 409, 17, '2026-05-22 10:00:00', '2026-05-22 10:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-21 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-21 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-21 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-21 10:00:00', NOW(), NOW());

-- ==================================================
-- Baris 144: clara
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9152-aca258', 29, 410, 17, 17, 
    'clara', '2026-05-23', '2026-05-24', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-23 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 410, 17, '2026-05-23 20:00:00', '2026-05-23 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 410, 17, '2026-05-24 20:00:00', '2026-05-24 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (29, '2026-05-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-23 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-23 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-23 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-23 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 145: daffa
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8357-470322', 33, 122, 17, 17, 
    'daffa', '2026-05-23', '2026-05-24', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-23 22:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 122, 17, '2026-05-23 22:00:00', '2026-05-23 22:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 122, 17, '2026-05-24 22:00:00', '2026-05-24 22:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (33, '2026-05-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-23 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-23 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-23 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-23 22:00:00', NOW(), NOW());

-- ==================================================
-- Baris 146: tesa
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9866-7fd6c3', 31, 411, 17, 17, 
    'tesa', '2026-05-23', '2026-05-24', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-23 15:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 411, 17, '2026-05-23 15:00:00', '2026-05-23 15:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 411, 17, '2026-05-24 15:00:00', '2026-05-24 15:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (31, '2026-05-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-23 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-23 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-23 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-23 15:00:00', NOW(), NOW());

-- ==================================================
-- Baris 147: silfia
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1049-ddf57e', 29, 412, 15, 15, 
    'silfia', '2026-05-23', '2026-05-24', 'daily', 1, 1, 
    'checked_out', 300000, 300000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 300000, 'IDR', 'full', '2026-05-23 15:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 412, 15, '2026-05-23 15:00:00', '2026-05-23 15:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 412, 15, '2026-05-24 19:00:00', '2026-05-24 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (29, '2026-05-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration', '2026-05-23 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration', '2026-05-23 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration', '2026-05-23 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration', '2026-05-23 15:00:00', NOW(), NOW());

-- ==================================================
-- Baris 148: imam
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2997-22852c', 32, 413, 17, 17, 
    'imam', '2026-05-23', '2026-05-24', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-23 16:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 413, 17, '2026-05-23 16:00:00', '2026-05-23 16:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 413, 17, '2026-05-24 16:00:00', '2026-05-24 16:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (32, '2026-05-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-23 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-23 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-23 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-23 16:00:00', NOW(), NOW());

-- ==================================================
-- Baris 149: vittha
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1820-0fddf8', 34, 414, 17, 17, 
    'vittha', '2026-05-23', '2026-05-24', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-23 18:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 414, 17, '2026-05-23 18:00:00', '2026-05-23 18:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 414, 17, '2026-05-24 18:00:00', '2026-05-24 18:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (34, '2026-05-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-23 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-23 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-23 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-23 18:00:00', NOW(), NOW());

-- ==================================================
-- Baris 150: mela
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7151-281aca', 44, 415, 17, 17, 
    'mela', '2026-05-23', '2026-05-24', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-23 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 415, 17, '2026-05-23 20:00:00', '2026-05-23 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 415, 17, '2026-05-24 20:00:00', '2026-05-24 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (44, '2026-05-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-23 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-23 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-23 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-23 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 151: ayu
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1799-107843', 42, 416, 17, 17, 
    'ayu', '2026-05-23', '2026-05-24', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-23 22:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 416, 17, '2026-05-23 22:00:00', '2026-05-23 22:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 416, 17, '2026-05-24 22:00:00', '2026-05-24 22:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-23 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-23 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-23 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-23 22:00:00', NOW(), NOW());

-- ==================================================
-- Baris 152: alvin
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2907-7adf34', 47, 417, 17, 17, 
    'alvin', '2026-05-23', '2026-05-24', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-23 21:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 417, 17, '2026-05-23 21:00:00', '2026-05-23 21:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 417, 17, '2026-05-24 21:00:00', '2026-05-24 21:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-05-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-23 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-23 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-23 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-23 21:00:00', NOW(), NOW());

-- ==================================================
-- Baris 153: saiful
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3888-919ff9', 36, 418, 17, 17, 
    'saiful', '2026-05-23', '2026-05-24', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-23 08:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 418, 17, '2026-05-23 08:00:00', '2026-05-23 08:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 418, 17, '2026-05-24 19:00:00', '2026-05-24 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-05-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-23 08:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-23 08:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-23 08:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-23 08:00:00', NOW(), NOW());

-- ==================================================
-- Baris 154: darul
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1161-9cebcd', 33, 419, 17, 17, 
    'darul', '2026-05-24', '2026-05-25', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-24 12:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 419, 17, '2026-05-24 12:00:00', '2026-05-24 12:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 419, 17, '2026-05-25 12:00:00', '2026-05-25 12:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (33, '2026-05-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-24 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-24 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-24 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-24 12:00:00', NOW(), NOW());

-- ==================================================
-- Baris 155: gizela
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9367-a972ca', 32, 420, 17, 17, 
    'gizela', '2026-05-24', '2026-05-25', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-24 09:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 420, 17, '2026-05-24 09:00:00', '2026-05-24 09:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 420, 17, '2026-05-25 09:00:00', '2026-05-25 09:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (32, '2026-05-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-24 09:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-24 09:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-24 09:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-24 09:00:00', NOW(), NOW());

-- ==================================================
-- Baris 156: arya
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5888-4baa8c', 30, 421, 17, 17, 
    'arya', '2026-05-25', '2026-05-26', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-25 10:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 421, 17, '2026-05-25 10:00:00', '2026-05-25 10:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 421, 17, '2026-05-26 10:00:00', '2026-05-26 10:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (30, '2026-05-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-25 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-25 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-25 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-25 10:00:00', NOW(), NOW());

-- ==================================================
-- Baris 157: rangga
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9619-5a15ec', 31, 352, 17, 17, 
    'rangga', '2026-05-25', '2026-05-26', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-25 11:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 352, 17, '2026-05-25 11:00:00', '2026-05-25 11:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 352, 17, '2026-05-26 11:00:00', '2026-05-26 11:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (31, '2026-05-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-25 11:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-25 11:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-25 11:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-25 11:00:00', NOW(), NOW());

-- ==================================================
-- Baris 158: raffi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5064-65e466', 29, 112, 17, 17, 
    'raffi', '2026-05-25', '2026-05-26', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-25 10:15:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 112, 17, '2026-05-25 10:15:00', '2026-05-25 10:15:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 112, 17, '2026-05-26 19:00:00', '2026-05-26 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (29, '2026-05-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-25 10:15:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-25 10:15:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-25 10:15:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-25 10:15:00', NOW(), NOW());

-- ==================================================
-- Baris 159: yolenta
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1363-4a8c13', 32, 422, 17, 17, 
    'yolenta', '2026-05-26', '2026-05-28', 'daily', 1, 2, 
    'checked_out', 450000, 450000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 450000, 'IDR', 'full', '2026-05-26 21:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 422, 17, '2026-05-26 21:00:00', '2026-05-26 21:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 422, 17, '2026-05-28 21:00:00', '2026-05-28 21:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (32, '2026-05-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (32, '2026-05-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-26 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-26 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-26 21:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-26 21:00:00', NOW(), NOW());

-- ==================================================
-- Baris 160: rizki
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6072-613b34', 43, 378, 17, 17, 
    'rizki', '2026-05-26', '2026-05-27', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-26 22:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 378, 17, '2026-05-26 22:00:00', '2026-05-26 22:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 378, 17, '2026-05-27 22:00:00', '2026-05-27 22:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (43, '2026-05-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-26 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-26 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-26 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-26 22:00:00', NOW(), NOW());

-- ==================================================
-- Baris 161: beyes
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7786-c0f538', 46, 277, 17, 17, 
    'beyes', '2026-05-26', '2026-05-27', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-26 23:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 277, 17, '2026-05-26 23:00:00', '2026-05-26 23:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 277, 17, '2026-05-27 23:00:00', '2026-05-27 23:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (46, '2026-05-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-26 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-26 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-26 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-26 23:00:00', NOW(), NOW());

-- ==================================================
-- Baris 162: ailah
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5535-98a08f', 36, 294, 17, 17, 
    'ailah', '2026-05-26', '2026-05-27', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-26 23:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 294, 17, '2026-05-26 23:00:00', '2026-05-26 23:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 294, 17, '2026-05-27 23:00:00', '2026-05-27 23:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-05-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-26 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-26 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-26 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-26 23:00:00', NOW(), NOW());

-- ==================================================
-- Baris 163: mita
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5070-d8ebad', 15, 393, 17, 17, 
    'mita', '2026-05-26', '2026-05-27', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-26 23:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 393, 17, '2026-05-26 23:00:00', '2026-05-26 23:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 393, 17, '2026-05-27 23:00:00', '2026-05-27 23:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (15, '2026-05-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-26 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-26 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-26 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-26 23:00:00', NOW(), NOW());

-- ==================================================
-- Baris 164: royyan
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9213-e55350', 40, 288, 17, 17, 
    'royyan', '2026-05-26', '2026-05-27', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-26 10:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 288, 17, '2026-05-26 10:00:00', '2026-05-26 10:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 288, 17, '2026-05-27 10:00:00', '2026-05-27 10:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (40, '2026-05-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-26 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-26 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-26 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-26 10:00:00', NOW(), NOW());

-- ==================================================
-- Baris 165: catur
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1385-92e772', 22, 423, 17, 17, 
    'catur', '2026-05-27', '2026-05-28', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-27 10:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 423, 17, '2026-05-27 10:00:00', '2026-05-27 10:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 423, 17, '2026-05-28 10:00:00', '2026-05-28 10:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (22, '2026-05-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-27 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-27 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-27 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-27 10:00:00', NOW(), NOW());

-- ==================================================
-- Baris 166: catur
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3142-21183e', 22, 423, 17, 17, 
    'catur', '2026-05-27', '2026-05-28', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-27 10:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 423, 17, '2026-05-27 10:00:00', '2026-05-27 10:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 423, 17, '2026-05-28 10:00:00', '2026-05-28 10:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (22, '2026-05-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-27 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-27 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-27 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-27 10:00:00', NOW(), NOW());

-- ==================================================
-- Baris 167: catur
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4658-d1a739', 22, 423, 17, 17, 
    'catur', '2026-05-27', '2026-05-28', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-27 10:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 423, 17, '2026-05-27 10:00:00', '2026-05-27 10:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 423, 17, '2026-05-28 10:00:00', '2026-05-28 10:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (22, '2026-05-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-27 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-27 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-27 10:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-27 10:00:00', NOW(), NOW());

-- ==================================================
-- Baris 168: fahrul
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9833-68d1ef', 30, 15, 17, 17, 
    'fahrul', '2026-05-27', '2026-05-28', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-27 11:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 15, 17, '2026-05-27 11:00:00', '2026-05-27 11:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 15, 17, '2026-05-28 11:00:00', '2026-05-28 11:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (30, '2026-05-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-27 11:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-27 11:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-27 11:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-27 11:00:00', NOW(), NOW());

-- ==================================================
-- Baris 169: nurul
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4285-874285', 29, 424, 17, 17, 
    'nurul', '2026-05-27', '2026-05-28', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-27 13:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 424, 17, '2026-05-27 13:00:00', '2026-05-27 13:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 424, 17, '2026-05-28 13:00:00', '2026-05-28 13:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (29, '2026-05-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-27 13:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-27 13:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-27 13:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-27 13:00:00', NOW(), NOW());

-- ==================================================
-- Baris 170: Agil
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6256-ab087d', 33, 336, 17, 17, 
    'Agil', '2026-05-28', '2026-05-29', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-28 14:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 336, 17, '2026-05-28 14:00:00', '2026-05-28 14:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 336, 17, '2026-05-29 14:00:00', '2026-05-29 14:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (33, '2026-05-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-28 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-28 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-28 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-28 14:00:00', NOW(), NOW());

-- ==================================================
-- Baris 171: rio
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2105-c5e202', 30, 425, 17, 17, 
    'rio', '2026-05-29', '2026-05-30', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-29 18:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 425, 17, '2026-05-29 18:00:00', '2026-05-29 18:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 425, 17, '2026-05-30 18:00:00', '2026-05-30 18:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (30, '2026-05-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-29 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-29 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-29 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-29 18:00:00', NOW(), NOW());

-- ==================================================
-- Baris 172: rio
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4727-5d0d38', 30, 425, 17, 17, 
    'rio', '2026-05-29', '2026-05-30', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-29 18:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 425, 17, '2026-05-29 18:00:00', '2026-05-29 18:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 425, 17, '2026-05-30 18:00:00', '2026-05-30 18:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (30, '2026-05-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-29 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-29 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-29 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-29 18:00:00', NOW(), NOW());

-- ==================================================
-- Baris 173: ferdiansyah
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8804-45e609', 34, 426, 17, 17, 
    'ferdiansyah', '2026-05-29', '2026-05-30', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-29 13:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 426, 17, '2026-05-29 13:00:00', '2026-05-29 13:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 426, 17, '2026-05-30 13:00:00', '2026-05-30 13:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (34, '2026-05-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-29 13:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-29 13:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-29 13:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-29 13:00:00', NOW(), NOW());

-- ==================================================
-- Baris 174: diandra
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6731-64c7b8', 33, 427, 17, 17, 
    'diandra', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-30 15:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 427, 17, '2026-05-30 15:30:00', '2026-05-30 15:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 427, 17, '2026-05-31 15:30:00', '2026-05-31 15:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (33, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 15:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 15:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 15:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 15:30:00', NOW(), NOW());

-- ==================================================
-- Baris 175: clarita
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3386-267780', 27, 428, 17, 17, 
    'clarita', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-30 16:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 428, 17, '2026-05-30 16:00:00', '2026-05-30 16:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 428, 17, '2026-05-31 16:00:00', '2026-05-31 16:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (27, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 16:00:00', NOW(), NOW());

-- ==================================================
-- Baris 176: ferdi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7737-1c7454', 26, 429, 17, 17, 
    'ferdi', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-30 14:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 429, 17, '2026-05-30 14:00:00', '2026-05-30 14:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 429, 17, '2026-05-31 14:00:00', '2026-05-31 14:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (26, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 14:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 14:00:00', NOW(), NOW());

-- ==================================================
-- Baris 177: akbar
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4326-d8d813', 51, 430, 17, 17, 
    'akbar', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 450000, 450000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 450000, 'IDR', 'full', '2026-05-30 16:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 430, 17, '2026-05-30 16:00:00', '2026-05-30 16:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 430, 17, '2026-05-31 16:00:00', '2026-05-31 16:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (51, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 16:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 16:00:00', NOW(), NOW());

-- ==================================================
-- Baris 178: johan
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4243-f63973', 32, 431, 17, 17, 
    'johan', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-30 18:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 431, 17, '2026-05-30 18:00:00', '2026-05-30 18:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 431, 17, '2026-05-31 18:00:00', '2026-05-31 18:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (32, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 18:00:00', NOW(), NOW());

-- ==================================================
-- Baris 179: nuraziz
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8643-e8bd49', 46, 432, 17, 17, 
    'nuraziz', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-30 18:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 432, 17, '2026-05-30 18:30:00', '2026-05-30 18:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 432, 17, '2026-05-31 18:30:00', '2026-05-31 18:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (46, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 18:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 18:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 18:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 18:30:00', NOW(), NOW());

-- ==================================================
-- Baris 180: fitria
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2309-7675aa', 36, 433, 17, 17, 
    'fitria', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-30 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 433, 17, '2026-05-30 19:00:00', '2026-05-30 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 433, 17, '2026-05-31 19:00:00', '2026-05-31 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 181: khusnul
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8412-5d82b9', 37, 343, 17, 17, 
    'khusnul', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-30 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 343, 17, '2026-05-30 19:00:00', '2026-05-30 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 343, 17, '2026-05-31 19:00:00', '2026-05-31 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (37, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 182: anisa
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3953-2e52ff', 25, 98, 17, 17, 
    'anisa', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 725000, 725000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 725000, 'IDR', 'full', '2026-05-30 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 98, 17, '2026-05-30 19:00:00', '2026-05-30 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 98, 17, '2026-05-31 19:00:00', '2026-05-31 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (25, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 183: putri
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2434-38825d', 10, 71, 17, 17, 
    'putri', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-30 18:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 71, 17, '2026-05-30 18:00:00', '2026-05-30 18:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 71, 17, '2026-05-31 18:00:00', '2026-05-31 18:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (10, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 18:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 18:00:00', NOW(), NOW());

-- ==================================================
-- Baris 184: yoga
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3914-cef322', 3, 382, 17, 17, 
    'yoga', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-30 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 382, 17, '2026-05-30 19:00:00', '2026-05-30 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 382, 17, '2026-05-31 19:00:00', '2026-05-31 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (3, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 185: luis
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4757-6c5198', 47, 434, 17, 17, 
    'luis', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-30 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 434, 17, '2026-05-30 20:00:00', '2026-05-30 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 434, 17, '2026-05-31 20:00:00', '2026-05-31 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 186: ridwan
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5008-872a0f', 31, 435, 17, 17, 
    'ridwan', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 225000, 225000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 225000, 'IDR', 'full', '2026-05-30 20:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 435, 17, '2026-05-30 20:00:00', '2026-05-30 20:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 435, 17, '2026-05-31 20:00:00', '2026-05-31 20:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (31, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 20:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 20:00:00', NOW(), NOW());

-- ==================================================
-- Baris 187: vicky
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3285-a3747b', 21, 436, 17, 17, 
    'vicky', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-30 20:23:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 436, 17, '2026-05-30 20:23:00', '2026-05-30 20:23:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 436, 17, '2026-05-31 20:23:00', '2026-05-31 20:23:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (21, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 20:23:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 20:23:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 20:23:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 20:23:00', NOW(), NOW());

-- ==================================================
-- Baris 188: alfy
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9273-6ba632', 38, 437, 17, 17, 
    'alfy', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-30 22:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 437, 17, '2026-05-30 22:00:00', '2026-05-30 22:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 437, 17, '2026-05-31 22:00:00', '2026-05-31 22:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (38, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 22:00:00', NOW(), NOW());

-- ==================================================
-- Baris 189: angelina
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3671-42aae9', 41, 390, 17, 17, 
    'angelina', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-05-30 22:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 390, 17, '2026-05-30 22:00:00', '2026-05-30 22:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 390, 17, '2026-05-31 22:00:00', '2026-05-31 22:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (41, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 22:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 22:00:00', NOW(), NOW());

-- ==================================================
-- Baris 190: alvin
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3166-f54cf2', 43, 417, 17, 17, 
    'alvin', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 417, 17, '2026-05-30 00:00:00', '2026-05-30 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 417, 17, '2026-05-31 00:00:00', '2026-05-31 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (43, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 191: mario
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7663-bef42a', 22, 438, 17, 17, 
    'mario', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-30 12:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 438, 17, '2026-05-30 12:00:00', '2026-05-30 12:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 438, 17, '2026-05-31 12:00:00', '2026-05-31 12:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (22, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 12:00:00', NOW(), NOW());

-- ==================================================
-- Baris 192: mario
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1232-001566', 23, 438, 17, 17, 
    'mario', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-30 12:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 438, 17, '2026-05-30 12:00:00', '2026-05-30 12:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 438, 17, '2026-05-31 12:00:00', '2026-05-31 12:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (23, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 12:00:00', NOW(), NOW());

-- ==================================================
-- Baris 193: mario
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5197-f5e08e', 24, 438, 17, 17, 
    'mario', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-05-30 12:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 438, 17, '2026-05-30 12:00:00', '2026-05-30 12:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 438, 17, '2026-05-31 12:00:00', '2026-05-31 12:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (24, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration', '2026-05-30 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration', '2026-05-30 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration', '2026-05-30 12:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration', '2026-05-30 12:00:00', NOW(), NOW());

-- ==================================================
-- Baris 194: wahyu
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8952-50cdf4', 34, 385, 14, 14, 
    'wahyu', '2026-05-30', '2026-05-31', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 385, 14, '2026-05-30 00:00:00', '2026-05-30 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 385, 14, '2026-05-31 00:00:00', '2026-05-31 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (34, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 195: mutiara
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7771-45e47d', 49, 439, 14, 14, 
    'mutiara', '2026-05-31', '2026-06-01', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 439, 14, '2026-05-31 00:00:00', '2026-05-31 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 439, 14, '2026-06-01 00:00:00', '2026-06-01 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (49, '2026-05-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 196: rani
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4713-00b18a', 37, 283, 14, 14, 
    'rani', '2026-05-31', '2026-06-01', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 283, 14, '2026-05-31 00:00:00', '2026-05-31 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 283, 14, '2026-06-01 00:00:00', '2026-06-01 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (37, '2026-05-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 197: amir
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9712-967dad', 59, 440, 14, 14, 
    'amir', '2026-05-31', '2026-06-30', 'monthly', 1, 30, 
    'checked_in', 3000000, 3000000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 3000000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 440, 14, '2026-05-31 00:00:00', '2026-05-31 00:00:00', 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-05-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 200: julian
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8071-059bf6', 44, 441, 14, 14, 
    'julian', '2026-07-01', '2026-07-02', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 441, 14, '2026-07-01 00:00:00', '2026-07-01 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 441, 14, '2026-07-02 00:00:00', '2026-07-02 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (44, '2026-07-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 201: hasto
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7323-f1c9b5', 28, 83, 14, 14, 
    'hasto', '2026-06-01', '2026-06-02', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 83, 14, '2026-06-01 00:00:00', '2026-06-01 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 83, 14, '2026-06-02 00:00:00', '2026-06-02 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (28, '2026-06-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 202: nabila ex 10jm
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8103-8f8f5b', 15, 442, 14, 14, 
    'nabila ex 10jm', '2026-06-10', '2026-06-11', 'daily', 1, 1, 
    'checked_out', 200000, 200000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 200000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 442, 14, '2026-06-10 00:00:00', '2026-06-10 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 442, 14, '2026-06-11 00:00:00', '2026-06-11 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (15, '2026-06-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 203: yani ex 10jm
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1978-e5cda3', 43, 18, 14, 14, 
    'yani ex 10jm', '2026-05-15', '2026-05-16', 'daily', 1, 1, 
    'checked_out', 200000, 200000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 200000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 18, 14, '2026-05-15 00:00:00', '2026-05-15 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 18, 14, '2026-05-16 00:00:00', '2026-05-16 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (43, '2026-05-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 204: rizky
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4055-88c19f', 38, 28, 14, 14, 
    'rizky', '2026-05-16', '2026-05-17', 'daily', 1, 1, 
    'checked_out', 325000, 325000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 325000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 28, 14, '2026-05-16 00:00:00', '2026-05-16 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 28, 14, '2026-05-17 00:00:00', '2026-05-17 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (38, '2026-05-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 207: anita
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7549-bf8fa4', 45, 29, 13, 13, 
    'anita', '2026-05-23', '2026-05-24', 'daily', 1, 1, 
    'checked_out', 100000, 100000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 100000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 29, 13, '2026-05-23 00:00:00', '2026-05-23 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 29, 13, '2026-05-24 00:00:00', '2026-05-24 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-05-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 208: anita
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3778-d2fbee', 45, 29, 13, 13, 
    'anita', '2026-05-23', '2026-05-24', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 29, 13, '2026-05-23 00:00:00', '2026-05-23 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 29, 13, '2026-05-24 00:00:00', '2026-05-24 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-05-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 209: anita
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8220-968302', 45, 29, 13, 13, 
    'anita', '2026-05-24', '2026-05-25', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 29, 13, '2026-05-24 00:00:00', '2026-05-24 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 29, 13, '2026-05-25 00:00:00', '2026-05-25 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-05-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 210: anita
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4871-54025d', 45, 29, 13, 13, 
    'anita', '2026-05-27', '2026-05-28', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 29, 13, '2026-05-27 00:00:00', '2026-05-27 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 29, 13, '2026-05-28 00:00:00', '2026-05-28 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-05-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 211: alen
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7719-0c89d6', 20, 443, 13, 13, 
    'alen', '2026-05-03', '2026-06-02', 'monthly', 1, 30, 
    'checked_out', 3000000, 3000000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 3000000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 443, 13, '2026-05-03 00:00:00', '2026-05-03 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 443, 13, '2026-06-02 00:00:00', '2026-06-02 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-05-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 212: ancha
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3362-509f50', 25, 444, 13, 13, 
    'ancha', '2026-05-31', '2026-06-01', 'daily', 1, 1, 
    'checked_out', 800000, 800000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 800000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 444, 13, '2026-05-31 00:00:00', '2026-05-31 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 444, 13, '2026-06-01 00:00:00', '2026-06-01 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (25, '2026-05-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 213: hakim
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9652-aeca14', 42, 445, 13, 13, 
    'hakim', '2026-05-31', '2026-06-07', 'daily', 1, 7, 
    'checked_out', 1400000, 1400000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 1400000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 445, 13, '2026-05-31 00:00:00', '2026-05-31 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 445, 13, '2026-06-07 00:00:00', '2026-06-07 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-05-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 214: edo
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6458-390cd8', 21, 446, 13, 13, 
    'edo', '2026-06-04', '2026-06-05', 'daily', 1, 1, 
    'checked_out', 450000, 450000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 450000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 446, 13, '2026-06-04 00:00:00', '2026-06-04 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 446, 13, '2026-06-05 00:00:00', '2026-06-05 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (21, '2026-06-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 215: romli
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9613-06cdaf', 17, 447, 13, 13, 
    'romli', '2026-06-08', '2026-07-08', 'monthly', 1, 30, 
    'checked_in', 3000000, 3000000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 3000000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 447, 13, '2026-06-08 00:00:00', '2026-06-08 00:00:00', 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-06-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-07-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-07-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-07-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-07-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-07-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-07-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (17, '2026-07-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 216: wendy
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1493-208263', 40, 448, 13, 13, 
    'wendy', '2026-06-08', '2026-06-09', 'daily', 1, 1, 
    'checked_out', 300000, 300000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 300000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 448, 13, '2026-06-08 00:00:00', '2026-06-08 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 448, 13, '2026-06-09 00:00:00', '2026-06-09 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (40, '2026-06-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 217: cindy
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8541-105aa6', 26, 353, 13, 13, 
    'cindy', '2026-06-09', '2026-06-10', 'daily', 1, 1, 
    'checked_out', 325000, 325000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 325000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 353, 13, '2026-06-09 00:00:00', '2026-06-09 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 353, 13, '2026-06-10 00:00:00', '2026-06-10 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (26, '2026-06-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration', NOW(), NOW(), NOW());


COMMIT;
