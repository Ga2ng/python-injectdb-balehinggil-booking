START TRANSACTION;

-- ==================================================
-- Baris 2: Rifki
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8465-19fdc3', 44, 399, 15, 15, 
    'Rifki', '2026-06-29', '2026-06-30', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, '2026-06-29 23:54:00', '2026-06-29 23:54:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-29 23:54:00', '2026-06-29 23:54:00', '2026-06-29 23:54:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 399, 15, '2026-06-29 23:54:00', '2026-06-29 23:54:00', 0, '2026-06-29 23:54:00', '2026-06-29 23:54:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 399, 15, '2026-06-30 00:12:00', '2026-06-30 00:12:00', 0, 0, '2026-06-29 23:54:00', '2026-06-29 23:54:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (44, '2026-06-29', 'occupied', @booking_id, '2026-06-29 23:54:00', '2026-06-29 23:54:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-29 23:54:00', '2026-06-29 23:54:00', '2026-06-29 23:54:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-29 23:54:00', '2026-06-29 23:54:00', '2026-06-29 23:54:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-29 23:54:00', '2026-06-29 23:54:00', '2026-06-29 23:54:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-30 00:12:00', '2026-06-29 23:54:00', '2026-06-29 23:54:00');

-- ==================================================
-- Baris 3: Nabilah Martha Putri
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7794-766a0e', 38, 11, 15, 15, 
    'Nabilah Martha Putri', '2026-06-26', '2026-06-27', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, '2026-06-26 23:10:00', '2026-06-26 23:10:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-06-26 23:10:00', '2026-06-26 23:10:00', '2026-06-26 23:10:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 11, 15, '2026-06-26 23:10:00', '2026-06-26 23:10:00', 0, '2026-06-26 23:10:00', '2026-06-26 23:10:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 11, 15, '2026-06-27 21:00:00', '2026-06-27 21:00:00', 0, 0, '2026-06-26 23:10:00', '2026-06-26 23:10:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (38, '2026-06-26', 'occupied', @booking_id, '2026-06-26 23:10:00', '2026-06-26 23:10:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-26 23:10:00', '2026-06-26 23:10:00', '2026-06-26 23:10:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-26 23:10:00', '2026-06-26 23:10:00', '2026-06-26 23:10:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-26 23:10:00', '2026-06-26 23:10:00', '2026-06-26 23:10:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-27 21:00:00', '2026-06-26 23:10:00', '2026-06-26 23:10:00');

-- ==================================================
-- Baris 4: Weny Auliya
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2453-86423c', 3, 22, 15, 15, 
    'Weny Auliya', '2026-06-26', '2026-06-27', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, '2026-06-26 01:00:00', '2026-06-26 01:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-06-26 01:00:00', '2026-06-26 01:00:00', '2026-06-26 01:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 22, 15, '2026-06-26 01:00:00', '2026-06-26 01:00:00', 0, '2026-06-26 01:00:00', '2026-06-26 01:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 22, 15, '2026-06-27 00:30:00', '2026-06-27 00:30:00', 0, 0, '2026-06-26 01:00:00', '2026-06-26 01:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (3, '2026-06-26', 'occupied', @booking_id, '2026-06-26 01:00:00', '2026-06-26 01:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-26 01:00:00', '2026-06-26 01:00:00', '2026-06-26 01:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-26 01:00:00', '2026-06-26 01:00:00', '2026-06-26 01:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-26 01:00:00', '2026-06-26 01:00:00', '2026-06-26 01:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-27 00:30:00', '2026-06-26 01:00:00', '2026-06-26 01:00:00');

-- ==================================================
-- Baris 5: Farida
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3684-85aeae', 15, 655, 15, 15, 
    'Farida', '2026-06-25', '2026-06-26', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, '2026-06-25 00:00:00', '2026-06-25 00:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-25 00:00:00', '2026-06-25 00:00:00', '2026-06-25 00:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 655, 15, '2026-06-25 00:00:00', '2026-06-25 00:00:00', 0, '2026-06-25 00:00:00', '2026-06-25 00:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 655, 15, '2026-06-26 00:00:00', '2026-06-26 00:00:00', 0, 0, '2026-06-25 00:00:00', '2026-06-25 00:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (15, '2026-06-25', 'occupied', @booking_id, '2026-06-25 00:00:00', '2026-06-25 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-25 00:00:00', '2026-06-25 00:00:00', '2026-06-25 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-25 00:00:00', '2026-06-25 00:00:00', '2026-06-25 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-25 00:00:00', '2026-06-25 00:00:00', '2026-06-25 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-26 00:00:00', '2026-06-25 00:00:00', '2026-06-25 00:00:00');

-- ==================================================
-- Baris 6: Hadiansyah
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8428-b16ecd', 21, 656, 15, 15, 
    'Hadiansyah', '2026-06-24', '2026-06-25', 'daily', 1, 1, 
    'checked_out', 450000, 450000, 'IDR', 'migration_2', @payment_type_id, '2026-06-24 00:00:00', '2026-06-24 00:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 450000, 'IDR', 'full', '2026-06-24 00:00:00', '2026-06-24 00:00:00', '2026-06-24 00:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 656, 15, '2026-06-24 00:00:00', '2026-06-24 00:00:00', 0, '2026-06-24 00:00:00', '2026-06-24 00:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 656, 15, '2026-06-25 00:00:00', '2026-06-25 00:00:00', 0, 0, '2026-06-24 00:00:00', '2026-06-24 00:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (21, '2026-06-24', 'occupied', @booking_id, '2026-06-24 00:00:00', '2026-06-24 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-24 00:00:00', '2026-06-24 00:00:00', '2026-06-24 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-24 00:00:00', '2026-06-24 00:00:00', '2026-06-24 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-24 00:00:00', '2026-06-24 00:00:00', '2026-06-24 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-25 00:00:00', '2026-06-24 00:00:00', '2026-06-24 00:00:00');

-- ==================================================
-- Baris 7: I Nyoman Sudarsana
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2718-5929ae', 39, 75, 15, 15, 
    'I Nyoman Sudarsana', '2026-06-18', '2026-07-18', 'monthly', 1, 30, 
    'checked_in', 3000000, 3000000, 'IDR', 'migration_2', @payment_type_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 3000000, 'IDR', 'full', '2026-06-18 14:00:00', '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 75, 15, '2026-06-18 00:00:00', '2026-06-18 00:00:00', 0, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-18', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-19', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-20', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-21', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-22', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-23', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-24', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-25', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-26', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-27', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-28', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-29', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-30', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-01', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-02', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-03', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-04', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-05', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-06', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-07', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-08', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-09', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-10', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-11', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-12', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-13', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-14', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-15', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-16', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-17', 'occupied', @booking_id, '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-18 14:00:00', '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-18 14:00:00', '2026-06-18 14:00:00', '2026-06-18 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-18 00:00:00', '2026-06-18 14:00:00', '2026-06-18 14:00:00');

-- ==================================================
-- Baris 8: Achmad Ranov
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9605-de529e', 34, 58, 15, 15, 
    'Achmad Ranov', '2026-06-08', '2026-06-09', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, '2026-06-08 08:00:00', '2026-06-08 08:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-08 08:00:00', '2026-06-08 08:00:00', '2026-06-08 08:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 58, 15, '2026-06-08 08:00:00', '2026-06-08 08:00:00', 0, '2026-06-08 08:00:00', '2026-06-08 08:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 58, 15, '2026-06-09 06:00:00', '2026-06-09 06:00:00', 0, 0, '2026-06-08 08:00:00', '2026-06-08 08:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (34, '2026-06-08', 'occupied', @booking_id, '2026-06-08 08:00:00', '2026-06-08 08:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-08 08:00:00', '2026-06-08 08:00:00', '2026-06-08 08:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-08 08:00:00', '2026-06-08 08:00:00', '2026-06-08 08:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-08 08:00:00', '2026-06-08 08:00:00', '2026-06-08 08:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-09 06:00:00', '2026-06-08 08:00:00', '2026-06-08 08:00:00');

-- ==================================================
-- Baris 9: Indira Fitri Wahyuni
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7273-140bbc', 47, 303, 15, 15, 
    'Indira Fitri Wahyuni', '2026-06-09', '2026-06-12', 'daily', 1, 3, 
    'checked_out', 825000, 825000, 'IDR', 'migration_2', @payment_type_id, '2026-06-09 08:00:00', '2026-06-09 08:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 825000, 'IDR', 'full', '2026-06-09 08:00:00', '2026-06-09 08:00:00', '2026-06-09 08:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 303, 15, '2026-06-09 08:00:00', '2026-06-09 08:00:00', 0, '2026-06-09 08:00:00', '2026-06-09 08:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 303, 15, '2026-06-12 08:00:00', '2026-06-12 08:00:00', 0, 0, '2026-06-09 08:00:00', '2026-06-09 08:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-06-09', 'occupied', @booking_id, '2026-06-09 08:00:00', '2026-06-09 08:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-06-10', 'occupied', @booking_id, '2026-06-09 08:00:00', '2026-06-09 08:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-06-11', 'occupied', @booking_id, '2026-06-09 08:00:00', '2026-06-09 08:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-09 08:00:00', '2026-06-09 08:00:00', '2026-06-09 08:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-09 08:00:00', '2026-06-09 08:00:00', '2026-06-09 08:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-09 08:00:00', '2026-06-09 08:00:00', '2026-06-09 08:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-12 08:00:00', '2026-06-09 08:00:00', '2026-06-09 08:00:00');

-- ==================================================
-- Baris 10: Rafi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9026-152e69', 35, 47, 15, 15, 
    'Rafi', '2026-06-13', '2026-06-14', 'daily', 1, 1, 
    'checked_out', 325000, 325000, 'IDR', 'migration_2', @payment_type_id, '2026-06-13 00:00:00', '2026-06-13 00:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 325000, 'IDR', 'full', '2026-06-13 00:00:00', '2026-06-13 00:00:00', '2026-06-13 00:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 47, 15, '2026-06-13 00:00:00', '2026-06-13 00:00:00', 0, '2026-06-13 00:00:00', '2026-06-13 00:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 47, 15, '2026-06-14 00:00:00', '2026-06-14 00:00:00', 0, 0, '2026-06-13 00:00:00', '2026-06-13 00:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (35, '2026-06-13', 'occupied', @booking_id, '2026-06-13 00:00:00', '2026-06-13 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-13 00:00:00', '2026-06-13 00:00:00', '2026-06-13 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-13 00:00:00', '2026-06-13 00:00:00', '2026-06-13 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-13 00:00:00', '2026-06-13 00:00:00', '2026-06-13 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-14 00:00:00', '2026-06-13 00:00:00', '2026-06-13 00:00:00');

-- ==================================================
-- Baris 11: BERNADETHA
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1505-4c540c', 11, 657, 15, 15, 
    'BERNADETHA', '2026-06-13', '2026-06-14', 'daily', 1, 1, 
    'checked_out', 525000, 525000, 'IDR', 'migration_2', @payment_type_id, '2026-06-13 13:30:00', '2026-06-13 13:30:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 525000, 'IDR', 'full', '2026-06-13 13:30:00', '2026-06-13 13:30:00', '2026-06-13 13:30:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 657, 15, '2026-06-13 13:30:00', '2026-06-13 13:30:00', 0, '2026-06-13 13:30:00', '2026-06-13 13:30:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 657, 15, '2026-06-14 13:30:00', '2026-06-14 13:30:00', 0, 0, '2026-06-13 13:30:00', '2026-06-13 13:30:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (11, '2026-06-13', 'occupied', @booking_id, '2026-06-13 13:30:00', '2026-06-13 13:30:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-13 13:30:00', '2026-06-13 13:30:00', '2026-06-13 13:30:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-13 13:30:00', '2026-06-13 13:30:00', '2026-06-13 13:30:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-13 13:30:00', '2026-06-13 13:30:00', '2026-06-13 13:30:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-14 13:30:00', '2026-06-13 13:30:00', '2026-06-13 13:30:00');

-- ==================================================
-- Baris 12: Wahyuni
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7901-967eba', 15, 658, 15, 15, 
    'Wahyuni', '2026-06-14', '2026-06-15', 'daily', 1, 1, 
    'checked_out', 300000, 300000, 'IDR', 'migration_2', @payment_type_id, '2026-06-14 00:37:00', '2026-06-14 00:37:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 300000, 'IDR', 'full', '2026-06-14 00:37:00', '2026-06-14 00:37:00', '2026-06-14 00:37:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 658, 15, '2026-06-14 00:37:00', '2026-06-14 00:37:00', 0, '2026-06-14 00:37:00', '2026-06-14 00:37:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 658, 15, '2026-06-15 00:00:00', '2026-06-15 00:00:00', 0, 0, '2026-06-14 00:37:00', '2026-06-14 00:37:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (15, '2026-06-14', 'occupied', @booking_id, '2026-06-14 00:37:00', '2026-06-14 00:37:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-14 00:37:00', '2026-06-14 00:37:00', '2026-06-14 00:37:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-14 00:37:00', '2026-06-14 00:37:00', '2026-06-14 00:37:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-14 00:37:00', '2026-06-14 00:37:00', '2026-06-14 00:37:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-15 00:00:00', '2026-06-14 00:37:00', '2026-06-14 00:37:00');

-- ==================================================
-- Baris 13: ADRIAN PRATAMA
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5657-cf5747', 40, 659, 15, 15, 
    'ADRIAN PRATAMA', '2026-06-14', '2026-06-15', 'daily', 1, 1, 
    'checked_out', 300000, 300000, 'IDR', 'migration_2', @payment_type_id, '2026-06-14 01:00:00', '2026-06-14 01:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 300000, 'IDR', 'full', '2026-06-14 01:00:00', '2026-06-14 01:00:00', '2026-06-14 01:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 659, 15, '2026-06-14 01:00:00', '2026-06-14 01:00:00', 0, '2026-06-14 01:00:00', '2026-06-14 01:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 659, 15, '2026-06-15 01:00:00', '2026-06-15 01:00:00', 0, 0, '2026-06-14 01:00:00', '2026-06-14 01:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (40, '2026-06-14', 'occupied', @booking_id, '2026-06-14 01:00:00', '2026-06-14 01:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-14 01:00:00', '2026-06-14 01:00:00', '2026-06-14 01:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-14 01:00:00', '2026-06-14 01:00:00', '2026-06-14 01:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-14 01:00:00', '2026-06-14 01:00:00', '2026-06-14 01:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-15 01:00:00', '2026-06-14 01:00:00', '2026-06-14 01:00:00');

-- ==================================================
-- Baris 14: jihan Umaira
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8684-c410ae', 3, 110, 15, 15, 
    'jihan Umaira', '2026-06-17', '2026-06-18', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, '2026-06-17 00:00:00', '2026-06-17 00:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-06-17 00:00:00', '2026-06-17 00:00:00', '2026-06-17 00:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 110, 15, '2026-06-17 00:00:00', '2026-06-17 00:00:00', 0, '2026-06-17 00:00:00', '2026-06-17 00:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 110, 15, '2026-06-18 00:00:00', '2026-06-18 00:00:00', 0, 0, '2026-06-17 00:00:00', '2026-06-17 00:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (3, '2026-06-17', 'occupied', @booking_id, '2026-06-17 00:00:00', '2026-06-17 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-17 00:00:00', '2026-06-17 00:00:00', '2026-06-17 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-17 00:00:00', '2026-06-17 00:00:00', '2026-06-17 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-17 00:00:00', '2026-06-17 00:00:00', '2026-06-17 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-18 00:00:00', '2026-06-17 00:00:00', '2026-06-17 00:00:00');

-- ==================================================
-- Baris 15: Abdullah
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9819-72083e', 42, 408, 15, 15, 
    'Abdullah', '2026-06-18', '2026-06-19', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, '2026-06-18 00:00:00', '2026-06-18 00:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-06-18 00:00:00', '2026-06-18 00:00:00', '2026-06-18 00:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 408, 15, '2026-06-18 00:00:00', '2026-06-18 00:00:00', 0, '2026-06-18 00:00:00', '2026-06-18 00:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 408, 15, '2026-06-19 00:00:00', '2026-06-19 00:00:00', 0, 0, '2026-06-18 00:00:00', '2026-06-18 00:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-18', 'occupied', @booking_id, '2026-06-18 00:00:00', '2026-06-18 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-18 00:00:00', '2026-06-18 00:00:00', '2026-06-18 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-18 00:00:00', '2026-06-18 00:00:00', '2026-06-18 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-18 00:00:00', '2026-06-18 00:00:00', '2026-06-18 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-19 00:00:00', '2026-06-18 00:00:00', '2026-06-18 00:00:00');

-- ==================================================
-- Baris 16: Farah
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3510-2a1ad9', 15, 609, 15, 15, 
    'Farah', '2026-06-19', '2026-06-20', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, '2026-06-19 00:00:00', '2026-06-19 00:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-19 00:00:00', '2026-06-19 00:00:00', '2026-06-19 00:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 609, 15, '2026-06-19 00:00:00', '2026-06-19 00:00:00', 0, '2026-06-19 00:00:00', '2026-06-19 00:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 609, 15, '2026-06-20 00:00:00', '2026-06-20 00:00:00', 0, 0, '2026-06-19 00:00:00', '2026-06-19 00:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (15, '2026-06-19', 'occupied', @booking_id, '2026-06-19 00:00:00', '2026-06-19 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-19 00:00:00', '2026-06-19 00:00:00', '2026-06-19 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-19 00:00:00', '2026-06-19 00:00:00', '2026-06-19 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-19 00:00:00', '2026-06-19 00:00:00', '2026-06-19 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-20 00:00:00', '2026-06-19 00:00:00', '2026-06-19 00:00:00');

-- ==================================================
-- Baris 17: Wahyu
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5986-c7a54e', 34, 385, 15, 15, 
    'Wahyu', '2026-06-19', '2026-06-20', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, '2026-06-19 02:00:00', '2026-06-19 02:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-19 02:00:00', '2026-06-19 02:00:00', '2026-06-19 02:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 385, 15, '2026-06-19 02:00:00', '2026-06-19 02:00:00', 0, '2026-06-19 02:00:00', '2026-06-19 02:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 385, 15, '2026-06-20 02:00:00', '2026-06-20 02:00:00', 0, 0, '2026-06-19 02:00:00', '2026-06-19 02:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (34, '2026-06-19', 'occupied', @booking_id, '2026-06-19 02:00:00', '2026-06-19 02:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-19 02:00:00', '2026-06-19 02:00:00', '2026-06-19 02:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-19 02:00:00', '2026-06-19 02:00:00', '2026-06-19 02:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-19 02:00:00', '2026-06-19 02:00:00', '2026-06-19 02:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-20 02:00:00', '2026-06-19 02:00:00', '2026-06-19 02:00:00');

-- ==================================================
-- Baris 18: jihan Umaira
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3588-28da67', 10, 110, 15, 15, 
    'jihan Umaira', '2026-06-23', '2026-06-24', 'daily', 1, 1, 
    'checked_out', 450000, 450000, 'IDR', 'migration_2', @payment_type_id, '2026-06-23 20:15:00', '2026-06-23 20:15:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 450000, 'IDR', 'full', '2026-06-23 20:15:00', '2026-06-23 20:15:00', '2026-06-23 20:15:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 110, 15, '2026-06-23 20:15:00', '2026-06-23 20:15:00', 0, '2026-06-23 20:15:00', '2026-06-23 20:15:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 110, 15, '2026-06-24 08:20:00', '2026-06-24 08:20:00', 0, 0, '2026-06-23 20:15:00', '2026-06-23 20:15:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (10, '2026-06-23', 'occupied', @booking_id, '2026-06-23 20:15:00', '2026-06-23 20:15:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-23 20:15:00', '2026-06-23 20:15:00', '2026-06-23 20:15:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-23 20:15:00', '2026-06-23 20:15:00', '2026-06-23 20:15:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-23 20:15:00', '2026-06-23 20:15:00', '2026-06-23 20:15:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-24 08:20:00', '2026-06-23 20:15:00', '2026-06-23 20:15:00');

-- ==================================================
-- Baris 19: Dito
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6489-2ff3e3', 34, 326, 15, 15, 
    'Dito', '2026-06-04', '2026-06-05', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, '2026-06-04 19:00:00', '2026-06-04 19:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-04 19:00:00', '2026-06-04 19:00:00', '2026-06-04 19:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 326, 15, '2026-06-04 19:00:00', '2026-06-04 19:00:00', 0, '2026-06-04 19:00:00', '2026-06-04 19:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 326, 15, '2026-06-05 19:00:00', '2026-06-05 19:00:00', 0, 0, '2026-06-04 19:00:00', '2026-06-04 19:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (34, '2026-06-04', 'occupied', @booking_id, '2026-06-04 19:00:00', '2026-06-04 19:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-04 19:00:00', '2026-06-04 19:00:00', '2026-06-04 19:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-04 19:00:00', '2026-06-04 19:00:00', '2026-06-04 19:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-04 19:00:00', '2026-06-04 19:00:00', '2026-06-04 19:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-05 19:00:00', '2026-06-04 19:00:00', '2026-06-04 19:00:00');

-- ==================================================
-- Baris 20: Donny
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5989-5cf9ea', 51, 660, 15, 15, 
    'Donny', '2026-06-06', '2026-06-07', 'daily', 1, 1, 
    'checked_out', 525000, 525000, 'IDR', 'migration_2', @payment_type_id, '2026-06-06 23:00:00', '2026-06-06 23:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 525000, 'IDR', 'full', '2026-06-06 23:00:00', '2026-06-06 23:00:00', '2026-06-06 23:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 660, 15, '2026-06-06 23:00:00', '2026-06-06 23:00:00', 0, '2026-06-06 23:00:00', '2026-06-06 23:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 660, 15, '2026-06-07 23:00:00', '2026-06-07 23:00:00', 0, 0, '2026-06-06 23:00:00', '2026-06-06 23:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (51, '2026-06-06', 'occupied', @booking_id, '2026-06-06 23:00:00', '2026-06-06 23:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-06 23:00:00', '2026-06-06 23:00:00', '2026-06-06 23:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-06 23:00:00', '2026-06-06 23:00:00', '2026-06-06 23:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-06 23:00:00', '2026-06-06 23:00:00', '2026-06-06 23:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-07 23:00:00', '2026-06-06 23:00:00', '2026-06-06 23:00:00');

-- ==================================================
-- Baris 21: Gafani
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6191-97155d', 49, 661, 15, 15, 
    'Gafani', '2026-06-06', '2026-06-07', 'daily', 1, 1, 
    'checked_out', 325000, 325000, 'IDR', 'migration_2', @payment_type_id, '2026-06-06 23:27:00', '2026-06-06 23:27:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 325000, 'IDR', 'full', '2026-06-06 23:27:00', '2026-06-06 23:27:00', '2026-06-06 23:27:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 661, 15, '2026-06-06 23:27:00', '2026-06-06 23:27:00', 0, '2026-06-06 23:27:00', '2026-06-06 23:27:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 661, 15, '2026-06-07 23:30:00', '2026-06-07 23:30:00', 0, 0, '2026-06-06 23:27:00', '2026-06-06 23:27:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (49, '2026-06-06', 'occupied', @booking_id, '2026-06-06 23:27:00', '2026-06-06 23:27:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-06 23:27:00', '2026-06-06 23:27:00', '2026-06-06 23:27:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-06 23:27:00', '2026-06-06 23:27:00', '2026-06-06 23:27:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-06 23:27:00', '2026-06-06 23:27:00', '2026-06-06 23:27:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-07 23:30:00', '2026-06-06 23:27:00', '2026-06-06 23:27:00');

-- ==================================================
-- Baris 22: Weny Auliya
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5477-2d8b0c', 43, 44, 15, 15, 
    'Weny Auliya', '2026-06-07', '2026-06-08', 'daily', 1, 1, 
    'checked_out', 325000, 325000, 'IDR', 'migration_2', @payment_type_id, '2026-06-07 01:23:00', '2026-06-07 01:23:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 325000, 'IDR', 'full', '2026-06-07 01:23:00', '2026-06-07 01:23:00', '2026-06-07 01:23:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 44, 15, '2026-06-07 01:23:00', '2026-06-07 01:23:00', 0, '2026-06-07 01:23:00', '2026-06-07 01:23:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 44, 15, '2026-06-08 01:23:00', '2026-06-08 01:23:00', 0, 0, '2026-06-07 01:23:00', '2026-06-07 01:23:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (43, '2026-06-07', 'occupied', @booking_id, '2026-06-07 01:23:00', '2026-06-07 01:23:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-07 01:23:00', '2026-06-07 01:23:00', '2026-06-07 01:23:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-07 01:23:00', '2026-06-07 01:23:00', '2026-06-07 01:23:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-07 01:23:00', '2026-06-07 01:23:00', '2026-06-07 01:23:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-08 01:23:00', '2026-06-07 01:23:00', '2026-06-07 01:23:00');

-- ==================================================
-- Baris 23: Firza
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7832-590c69', 45, 48, 14, 14, 
    'Firza', '2026-06-02', '2026-06-03', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, '2026-06-02 22:40:00', '2026-06-02 22:40:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-06-02 22:40:00', '2026-06-02 22:40:00', '2026-06-02 22:40:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 48, 14, '2026-06-02 22:40:00', '2026-06-02 22:40:00', 0, '2026-06-02 22:40:00', '2026-06-02 22:40:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 48, 14, '2026-06-03 18:41:00', '2026-06-03 18:41:00', 0, 0, '2026-06-02 22:40:00', '2026-06-02 22:40:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-06-02', 'occupied', @booking_id, '2026-06-02 22:40:00', '2026-06-02 22:40:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 14, 'migration_2', '2026-06-02 22:40:00', '2026-06-02 22:40:00', '2026-06-02 22:40:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-02 22:40:00', '2026-06-02 22:40:00', '2026-06-02 22:40:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-02 22:40:00', '2026-06-02 22:40:00', '2026-06-02 22:40:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-03 18:41:00', '2026-06-02 22:40:00', '2026-06-02 22:40:00');

-- ==================================================
-- Baris 24: Amir
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5299-38b6a5', 59, 440, 14, 14, 
    'Amir', '2026-06-06', '2026-07-06', 'monthly', 1, 30, 
    'checked_in', 3000000, 3000000, 'IDR', 'migration_2', @payment_type_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 3000000, 'IDR', 'full', '2026-06-06 14:00:00', '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 440, 14, '2026-06-06 00:00:00', '2026-06-06 00:00:00', 0, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-06', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-07', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-08', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-09', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-10', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-11', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-12', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-13', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-14', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-15', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-16', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-17', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-18', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-19', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-20', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-21', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-22', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-23', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-24', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-25', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-26', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-27', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-28', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-29', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-30', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-07-01', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-07-02', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-07-03', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-07-04', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-07-05', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 14, 'migration_2', '2026-06-06 14:00:00', '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-06 14:00:00', '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-06 00:00:00', '2026-06-06 14:00:00', '2026-06-06 14:00:00');

-- ==================================================
-- Baris 25: Sekar
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2159-f1dd98', 40, 662, 14, 14, 
    'Sekar', '2026-06-15', '2026-06-16', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, '2026-06-15 00:00:00', '2026-06-15 00:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 662, 14, '2026-06-15 00:00:00', '2026-06-15 00:00:00', 0, '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 662, 14, '2026-06-16 18:22:00', '2026-06-16 18:22:00', 0, 0, '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (40, '2026-06-15', 'occupied', @booking_id, '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 14, 'migration_2', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-16 18:22:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');

-- ==================================================
-- Baris 26: Fahrul
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6613-1a3f8c', 37, 15, 14, 14, 
    'Fahrul', '2026-06-30', '2026-07-01', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, '2026-06-30 00:00:00', '2026-06-30 00:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-30 00:00:00', '2026-06-30 00:00:00', '2026-06-30 00:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 15, 14, '2026-06-30 00:00:00', '2026-06-30 00:00:00', 0, '2026-06-30 00:00:00', '2026-06-30 00:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 15, 14, '2026-07-01 10:02:00', '2026-07-01 10:02:00', 0, 0, '2026-06-30 00:00:00', '2026-06-30 00:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (37, '2026-06-30', 'occupied', @booking_id, '2026-06-30 00:00:00', '2026-06-30 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 14, 'migration_2', '2026-06-30 00:00:00', '2026-06-30 00:00:00', '2026-06-30 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-30 00:00:00', '2026-06-30 00:00:00', '2026-06-30 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-30 00:00:00', '2026-06-30 00:00:00', '2026-06-30 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-07-01 10:02:00', '2026-06-30 00:00:00', '2026-06-30 00:00:00');

-- ==================================================
-- Baris 27: siti rohmania
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3402-aca421', 44, 663, 14, 14, 
    'siti rohmania', '2026-06-15', '2026-06-16', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, '2026-06-15 00:00:00', '2026-06-15 00:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 252500, 'IDR', 'full', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 663, 14, '2026-06-15 00:00:00', '2026-06-15 00:00:00', 0, '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 663, 14, '2026-06-16 00:00:00', '2026-06-16 00:00:00', 0, 0, '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (44, '2026-06-15', 'occupied', @booking_id, '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 14, 'migration_2', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-16 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');

-- ==================================================
-- Baris 28: Siti Sungeati
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7085-f84f6a', 29, 463, 14, 14, 
    'Siti Sungeati', '2026-06-15', '2026-06-16', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, '2026-06-15 00:00:00', '2026-06-15 00:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 252500, 'IDR', 'full', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 463, 14, '2026-06-15 00:00:00', '2026-06-15 00:00:00', 0, '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 463, 14, '2026-06-16 18:40:00', '2026-06-16 18:40:00', 0, 0, '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (29, '2026-06-15', 'occupied', @booking_id, '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 14, 'migration_2', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-16 18:40:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');

-- ==================================================
-- Baris 29: anisa
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3770-4d2be4', 35, 98, 14, 14, 
    'anisa', '2026-06-04', '2026-06-05', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, '2026-06-04 16:33:00', '2026-06-04 16:33:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-06-04 16:33:00', '2026-06-04 16:33:00', '2026-06-04 16:33:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 98, 14, '2026-06-04 16:33:00', '2026-06-04 16:33:00', 0, '2026-06-04 16:33:00', '2026-06-04 16:33:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 98, 14, '2026-06-05 16:33:00', '2026-06-05 16:33:00', 0, 0, '2026-06-04 16:33:00', '2026-06-04 16:33:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (35, '2026-06-04', 'occupied', @booking_id, '2026-06-04 16:33:00', '2026-06-04 16:33:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 14, 'migration_2', '2026-06-04 16:33:00', '2026-06-04 16:33:00', '2026-06-04 16:33:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-04 16:33:00', '2026-06-04 16:33:00', '2026-06-04 16:33:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-04 16:33:00', '2026-06-04 16:33:00', '2026-06-04 16:33:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-05 16:33:00', '2026-06-04 16:33:00', '2026-06-04 16:33:00');

-- ==================================================
-- Baris 30: anisa
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5149-117c08', 38, 98, 14, 14, 
    'anisa', '2026-06-05', '2026-06-06', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, '2026-06-05 00:00:00', '2026-06-05 00:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-06-05 00:00:00', '2026-06-05 00:00:00', '2026-06-05 00:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 98, 14, '2026-06-05 00:00:00', '2026-06-05 00:00:00', 0, '2026-06-05 00:00:00', '2026-06-05 00:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 98, 14, '2026-06-06 20:54:00', '2026-06-06 20:54:00', 0, 0, '2026-06-05 00:00:00', '2026-06-05 00:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (38, '2026-06-05', 'occupied', @booking_id, '2026-06-05 00:00:00', '2026-06-05 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 14, 'migration_2', '2026-06-05 00:00:00', '2026-06-05 00:00:00', '2026-06-05 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-05 00:00:00', '2026-06-05 00:00:00', '2026-06-05 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-05 00:00:00', '2026-06-05 00:00:00', '2026-06-05 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-06 20:54:00', '2026-06-05 00:00:00', '2026-06-05 00:00:00');

-- ==================================================
-- Baris 31: arnesya/dimas
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8804-f1870d', 44, 664, 14, 14, 
    'arnesya/dimas', '2026-06-13', '2026-06-14', 'daily', 1, 1, 
    'checked_out', 300000, 300000, 'IDR', 'migration_2', @payment_type_id, '2026-06-13 03:37:00', '2026-06-13 03:37:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 300000, 'IDR', 'full', '2026-06-13 03:37:00', '2026-06-13 03:37:00', '2026-06-13 03:37:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 664, 14, '2026-06-13 03:37:00', '2026-06-13 03:37:00', 0, '2026-06-13 03:37:00', '2026-06-13 03:37:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 664, 14, '2026-06-14 03:30:00', '2026-06-14 03:30:00', 0, 0, '2026-06-13 03:37:00', '2026-06-13 03:37:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (44, '2026-06-13', 'occupied', @booking_id, '2026-06-13 03:37:00', '2026-06-13 03:37:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 14, 'migration_2', '2026-06-13 03:37:00', '2026-06-13 03:37:00', '2026-06-13 03:37:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-13 03:37:00', '2026-06-13 03:37:00', '2026-06-13 03:37:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-13 03:37:00', '2026-06-13 03:37:00', '2026-06-13 03:37:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-14 03:30:00', '2026-06-13 03:37:00', '2026-06-13 03:37:00');

-- ==================================================
-- Baris 32: runny
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4758-2b91a9', 36, 30, 14, 14, 
    'runny', '2026-06-26', '2026-06-27', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, '2026-06-26 00:00:00', '2026-06-26 00:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-26 00:00:00', '2026-06-26 00:00:00', '2026-06-26 00:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 30, 14, '2026-06-26 00:00:00', '2026-06-26 00:00:00', 0, '2026-06-26 00:00:00', '2026-06-26 00:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 30, 14, '2026-06-27 23:30:00', '2026-06-27 23:30:00', 0, 0, '2026-06-26 00:00:00', '2026-06-26 00:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-06-26', 'occupied', @booking_id, '2026-06-26 00:00:00', '2026-06-26 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 14, 'migration_2', '2026-06-26 00:00:00', '2026-06-26 00:00:00', '2026-06-26 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-26 00:00:00', '2026-06-26 00:00:00', '2026-06-26 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-26 00:00:00', '2026-06-26 00:00:00', '2026-06-26 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-27 23:30:00', '2026-06-26 00:00:00', '2026-06-26 00:00:00');

-- ==================================================
-- Baris 33: riski
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6504-8d02be', 37, 665, 14, 14, 
    'riski', '2026-06-26', '2026-06-27', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, '2026-06-26 17:30:00', '2026-06-26 17:30:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-26 17:30:00', '2026-06-26 17:30:00', '2026-06-26 17:30:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 665, 14, '2026-06-26 17:30:00', '2026-06-26 17:30:00', 0, '2026-06-26 17:30:00', '2026-06-26 17:30:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 665, 14, '2026-06-27 15:00:00', '2026-06-27 15:00:00', 0, 0, '2026-06-26 17:30:00', '2026-06-26 17:30:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (37, '2026-06-26', 'occupied', @booking_id, '2026-06-26 17:30:00', '2026-06-26 17:30:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 14, 'migration_2', '2026-06-26 17:30:00', '2026-06-26 17:30:00', '2026-06-26 17:30:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-26 17:30:00', '2026-06-26 17:30:00', '2026-06-26 17:30:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-26 17:30:00', '2026-06-26 17:30:00', '2026-06-26 17:30:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-27 15:00:00', '2026-06-26 17:30:00', '2026-06-26 17:30:00');

-- ==================================================
-- Baris 34: hasto
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7902-e3b16b', 28, 83, 14, 14, 
    'hasto', '2026-07-07', '2026-07-09', 'daily', 1, 2, 
    'checked_out', 500000, 500000, 'IDR', 'migration_2', @payment_type_id, '2026-07-07 15:00:00', '2026-07-07 15:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 500000, 'IDR', 'full', '2026-07-07 15:00:00', '2026-07-07 15:00:00', '2026-07-07 15:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 83, 14, '2026-07-07 15:00:00', '2026-07-07 15:00:00', 0, '2026-07-07 15:00:00', '2026-07-07 15:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 83, 14, '2026-07-09 12:02:00', '2026-07-09 12:02:00', 0, 0, '2026-07-07 15:00:00', '2026-07-07 15:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (28, '2026-07-07', 'occupied', @booking_id, '2026-07-07 15:00:00', '2026-07-07 15:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (28, '2026-07-08', 'occupied', @booking_id, '2026-07-07 15:00:00', '2026-07-07 15:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 14, 'migration_2', '2026-07-07 15:00:00', '2026-07-07 15:00:00', '2026-07-07 15:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-07-07 15:00:00', '2026-07-07 15:00:00', '2026-07-07 15:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-07-07 15:00:00', '2026-07-07 15:00:00', '2026-07-07 15:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-07-09 12:02:00', '2026-07-07 15:00:00', '2026-07-07 15:00:00');

-- ==================================================
-- Baris 35: Rayza
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7494-486d49', 15, 325, 15, 15, 
    'Rayza', '2026-06-01', '2026-06-02', 'daily', 1, 1, 
    'checked_out', 300000, 300000, 'IDR', 'migration_2', @payment_type_id, '2026-06-01 22:06:00', '2026-06-01 22:06:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 300000, 'IDR', 'full', '2026-06-01 22:06:00', '2026-06-01 22:06:00', '2026-06-01 22:06:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 325, 15, '2026-06-01 22:06:00', '2026-06-01 22:06:00', 0, '2026-06-01 22:06:00', '2026-06-01 22:06:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 325, 15, '2026-06-02 19:08:00', '2026-06-02 19:08:00', 0, 0, '2026-06-01 22:06:00', '2026-06-01 22:06:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (15, '2026-06-01', 'occupied', @booking_id, '2026-06-01 22:06:00', '2026-06-01 22:06:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-01 22:06:00', '2026-06-01 22:06:00', '2026-06-01 22:06:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-01 22:06:00', '2026-06-01 22:06:00', '2026-06-01 22:06:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-01 22:06:00', '2026-06-01 22:06:00', '2026-06-01 22:06:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-02 19:08:00', '2026-06-01 22:06:00', '2026-06-01 22:06:00');

-- ==================================================
-- Baris 36: Extend Vega
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2824-ed1f9c', 1, 666, 15, 15, 
    'Extend Vega', '2026-06-01', '2026-06-02', 'daily', 1, 1, 
    'checked_out', 150000, 150000, 'IDR', 'migration_2', @payment_type_id, '2026-06-01 00:13:00', '2026-06-01 00:13:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 150000, 'IDR', 'full', '2026-06-01 00:13:00', '2026-06-01 00:13:00', '2026-06-01 00:13:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 666, 15, '2026-06-01 00:13:00', '2026-06-01 00:13:00', 0, '2026-06-01 00:13:00', '2026-06-01 00:13:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 666, 15, '2026-06-02 07:42:00', '2026-06-02 07:42:00', 0, 0, '2026-06-01 00:13:00', '2026-06-01 00:13:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (1, '2026-06-01', 'occupied', @booking_id, '2026-06-01 00:13:00', '2026-06-01 00:13:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-01 00:13:00', '2026-06-01 00:13:00', '2026-06-01 00:13:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-01 00:13:00', '2026-06-01 00:13:00', '2026-06-01 00:13:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-01 00:13:00', '2026-06-01 00:13:00', '2026-06-01 00:13:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-02 07:42:00', '2026-06-01 00:13:00', '2026-06-01 00:13:00');

-- ==================================================
-- Baris 37: Fahmi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8455-033b2b', 27, 8, 15, 15, 
    'Fahmi', '2026-06-02', '2026-06-03', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, '2026-06-02 14:00:00', '2026-06-02 14:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-06-02 14:00:00', '2026-06-02 14:00:00', '2026-06-02 14:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 8, 15, '2026-06-02 00:00:00', '2026-06-02 00:00:00', 0, '2026-06-02 14:00:00', '2026-06-02 14:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 8, 15, '2026-06-03 00:00:00', '2026-06-03 00:00:00', 0, 0, '2026-06-02 14:00:00', '2026-06-02 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (27, '2026-06-02', 'occupied', @booking_id, '2026-06-02 14:00:00', '2026-06-02 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-02 14:00:00', '2026-06-02 14:00:00', '2026-06-02 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-02 14:00:00', '2026-06-02 14:00:00', '2026-06-02 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-02 00:00:00', '2026-06-02 14:00:00', '2026-06-02 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-03 00:00:00', '2026-06-02 14:00:00', '2026-06-02 14:00:00');

-- ==================================================
-- Baris 38: Ludfi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1962-c62016', 36, 302, 15, 15, 
    'Ludfi', '2026-06-09', '2026-06-10', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, '2026-06-09 08:42:00', '2026-06-09 08:42:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-09 08:42:00', '2026-06-09 08:42:00', '2026-06-09 08:42:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 302, 15, '2026-06-09 08:42:00', '2026-06-09 08:42:00', 0, '2026-06-09 08:42:00', '2026-06-09 08:42:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 302, 15, '2026-06-10 13:25:00', '2026-06-10 13:25:00', 0, 0, '2026-06-09 08:42:00', '2026-06-09 08:42:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-06-09', 'occupied', @booking_id, '2026-06-09 08:42:00', '2026-06-09 08:42:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-09 08:42:00', '2026-06-09 08:42:00', '2026-06-09 08:42:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-09 08:42:00', '2026-06-09 08:42:00', '2026-06-09 08:42:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-09 08:42:00', '2026-06-09 08:42:00', '2026-06-09 08:42:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-10 13:25:00', '2026-06-09 08:42:00', '2026-06-09 08:42:00');

-- ==================================================
-- Baris 39: Rivaldi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5580-59c49e', 29, 300, 15, 15, 
    'Rivaldi', '2026-06-10', '2026-06-11', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, '2026-06-10 22:12:00', '2026-06-10 22:12:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-10 22:12:00', '2026-06-10 22:12:00', '2026-06-10 22:12:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 300, 15, '2026-06-10 22:12:00', '2026-06-10 22:12:00', 0, '2026-06-10 22:12:00', '2026-06-10 22:12:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 300, 15, '2026-06-11 22:12:00', '2026-06-11 22:12:00', 0, 0, '2026-06-10 22:12:00', '2026-06-10 22:12:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (29, '2026-06-10', 'occupied', @booking_id, '2026-06-10 22:12:00', '2026-06-10 22:12:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 15, 'migration_2', '2026-06-10 22:12:00', '2026-06-10 22:12:00', '2026-06-10 22:12:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-10 22:12:00', '2026-06-10 22:12:00', '2026-06-10 22:12:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-10 22:12:00', '2026-06-10 22:12:00', '2026-06-10 22:12:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-11 22:12:00', '2026-06-10 22:12:00', '2026-06-10 22:12:00');

-- ==================================================
-- Baris 40: Marcelino
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6459-c8f393', 10, 667, 17, 17, 
    'Marcelino', '2026-06-06', '2026-06-07', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration_2', @payment_type_id, '2026-06-06 17:14:00', '2026-06-06 17:14:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-06-06 17:14:00', '2026-06-06 17:14:00', '2026-06-06 17:14:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 667, 17, '2026-06-06 17:14:00', '2026-06-06 17:14:00', 0, '2026-06-06 17:14:00', '2026-06-06 17:14:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 667, 17, '2026-06-07 17:02:00', '2026-06-07 17:02:00', 0, 0, '2026-06-06 17:14:00', '2026-06-06 17:14:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (10, '2026-06-06', 'occupied', @booking_id, '2026-06-06 17:14:00', '2026-06-06 17:14:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 17, 'migration_2', '2026-06-06 17:14:00', '2026-06-06 17:14:00', '2026-06-06 17:14:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration_2', '2026-06-06 17:14:00', '2026-06-06 17:14:00', '2026-06-06 17:14:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration_2', '2026-06-06 17:14:00', '2026-06-06 17:14:00', '2026-06-06 17:14:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration_2', '2026-06-07 17:02:00', '2026-06-06 17:14:00', '2026-06-06 17:14:00');

-- ==================================================
-- Baris 41: alen
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1359-e53b0e', 20, 443, 13, 13, 
    'alen', '2026-06-03', '2026-07-03', 'monthly', 1, 30, 
    'checked_in', 3000000, 3000000, 'IDR', 'migration_2', @payment_type_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 3000000, 'IDR', 'full', '2026-06-03 14:00:00', '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 443, 13, '2026-06-03 00:00:00', '2026-06-03 00:00:00', 0, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-03', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-04', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-05', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-06', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-07', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-08', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-09', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-10', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-11', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-12', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-13', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-14', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-15', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-16', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-17', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-18', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-19', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-20', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-21', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-22', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-23', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-24', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-25', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-26', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-27', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-28', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-29', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-30', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-07-01', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-07-02', 'occupied', @booking_id, '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 13, 'migration_2', '2026-06-03 14:00:00', '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-03 14:00:00', '2026-06-03 14:00:00', '2026-06-03 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-03 00:00:00', '2026-06-03 14:00:00', '2026-06-03 14:00:00');

-- ==================================================
-- Baris 42: cindy
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2780-f4e7b8', 26, 353, 13, 13, 
    'cindy', '2026-05-31', '2026-06-01', 'daily', 1, 1, 
    'checked_out', 325000, 325000, 'IDR', 'migration_2', @payment_type_id, '2026-05-31 18:15:00', '2026-05-31 18:15:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 325000, 'IDR', 'full', '2026-05-31 18:15:00', '2026-05-31 18:15:00', '2026-05-31 18:15:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 353, 13, '2026-05-31 18:15:00', '2026-05-31 18:15:00', 0, '2026-05-31 18:15:00', '2026-05-31 18:15:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 353, 13, '2026-06-01 18:15:00', '2026-06-01 18:15:00', 0, 0, '2026-05-31 18:15:00', '2026-05-31 18:15:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (26, '2026-05-31', 'occupied', @booking_id, '2026-05-31 18:15:00', '2026-05-31 18:15:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 13, 'migration_2', '2026-05-31 18:15:00', '2026-05-31 18:15:00', '2026-05-31 18:15:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-05-31 18:15:00', '2026-05-31 18:15:00', '2026-05-31 18:15:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-05-31 18:15:00', '2026-05-31 18:15:00', '2026-05-31 18:15:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-01 18:15:00', '2026-05-31 18:15:00', '2026-05-31 18:15:00');

-- ==================================================
-- Baris 43: cindy
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2023-44c774', 26, 353, 13, 13, 
    'cindy', '2026-06-01', '2026-06-02', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, '2026-06-01 18:15:00', '2026-06-01 18:15:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-06-01 18:15:00', '2026-06-01 18:15:00', '2026-06-01 18:15:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 353, 13, '2026-06-01 18:15:00', '2026-06-01 18:15:00', 0, '2026-06-01 18:15:00', '2026-06-01 18:15:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 353, 13, '2026-06-02 15:41:00', '2026-06-02 15:41:00', 0, 0, '2026-06-01 18:15:00', '2026-06-01 18:15:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (26, '2026-06-01', 'occupied', @booking_id, '2026-06-01 18:15:00', '2026-06-01 18:15:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 13, 'migration_2', '2026-06-01 18:15:00', '2026-06-01 18:15:00', '2026-06-01 18:15:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-01 18:15:00', '2026-06-01 18:15:00', '2026-06-01 18:15:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-01 18:15:00', '2026-06-01 18:15:00', '2026-06-01 18:15:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-02 15:41:00', '2026-06-01 18:15:00', '2026-06-01 18:15:00');

-- ==================================================
-- Baris 44: nanda
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5106-1772df', 46, 109, 13, 13, 
    'nanda', '2026-06-08', '2026-06-09', 'daily', 1, 1, 
    'checked_out', 20000, 20000, 'IDR', 'migration_2', @payment_type_id, '2026-06-08 11:24:00', '2026-06-08 11:24:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 20000, 'IDR', 'full', '2026-06-08 11:24:00', '2026-06-08 11:24:00', '2026-06-08 11:24:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 109, 13, '2026-06-08 11:24:00', '2026-06-08 11:24:00', 0, '2026-06-08 11:24:00', '2026-06-08 11:24:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 109, 13, '2026-06-09 22:37:00', '2026-06-09 22:37:00', 0, 0, '2026-06-08 11:24:00', '2026-06-08 11:24:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (46, '2026-06-08', 'occupied', @booking_id, '2026-06-08 11:24:00', '2026-06-08 11:24:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 13, 'migration_2', '2026-06-08 11:24:00', '2026-06-08 11:24:00', '2026-06-08 11:24:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-08 11:24:00', '2026-06-08 11:24:00', '2026-06-08 11:24:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-08 11:24:00', '2026-06-08 11:24:00', '2026-06-08 11:24:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-09 22:37:00', '2026-06-08 11:24:00', '2026-06-08 11:24:00');

-- ==================================================
-- Baris 45: Ali Dp bulanan
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3284-6601b2', 45, 668, 13, 13, 
    'Ali Dp bulanan', '2026-06-30', '2026-07-30', 'monthly', 1, 30, 
    'checked_in', 1000000, 1000000, 'IDR', 'migration_2', @payment_type_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 1000000, 'IDR', 'full', '2026-06-30 14:00:00', '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 668, 13, '2026-06-30 00:00:00', '2026-06-30 00:00:00', 0, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-06-30', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-01', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-02', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-03', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-04', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-05', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-06', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-07', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-08', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-09', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-10', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-11', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-12', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-13', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-14', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-15', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-16', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-17', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-18', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-19', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-20', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-21', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-22', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-23', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-24', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-25', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-26', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-27', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-28', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-29', 'occupied', @booking_id, '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 13, 'migration_2', '2026-06-30 14:00:00', '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-30 14:00:00', '2026-06-30 14:00:00', '2026-06-30 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-30 00:00:00', '2026-06-30 14:00:00', '2026-06-30 14:00:00');

-- ==================================================
-- Baris 46: Nafiza Dp.tahunan
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9844-09743c', 67, 669, 13, 13, 
    'Nafiza Dp.tahunan', '2026-06-06', '2027-06-06', 'yearly', 1, 365, 
    'checked_in', 500000, 500000, 'IDR', 'migration_2', @payment_type_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 500000, 'IDR', 'full', '2026-06-06 14:00:00', '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 669, 13, '2026-06-06 00:00:00', '2026-06-06 00:00:00', 0, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-06', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-07', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-08', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-09', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-10', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-11', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-12', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-13', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-14', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-15', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-16', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-17', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-18', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-19', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-20', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-21', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-22', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-23', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-24', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-25', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-26', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-27', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-28', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-29', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-06-30', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-01', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-02', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-03', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-04', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-05', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-06', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-07', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-08', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-09', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-10', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-11', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-12', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-13', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-14', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-15', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-16', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-17', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-18', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-19', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-20', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-21', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-22', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-23', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-24', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-25', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-26', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-27', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-28', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-29', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-30', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-07-31', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-01', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-02', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-03', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-04', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-05', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-06', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-07', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-08', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-09', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-10', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-11', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-12', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-13', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-14', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-15', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-16', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-17', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-18', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-19', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-20', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-21', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-22', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-23', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-24', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-25', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-26', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-27', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-28', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-29', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-30', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-08-31', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-01', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-02', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-03', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-04', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-05', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-06', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-07', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-08', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-09', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-10', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-11', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-12', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-13', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-14', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-15', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-16', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-17', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-18', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-19', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-20', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-21', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-22', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-23', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-24', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-25', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-26', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-27', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-28', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-29', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-09-30', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-01', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-02', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-03', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-04', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-05', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-06', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-07', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-08', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-09', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-10', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-11', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-12', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-13', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-14', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-15', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-16', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-17', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-18', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-19', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-20', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-21', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-22', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-23', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-24', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-25', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-26', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-27', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-28', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-29', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-30', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-10-31', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-01', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-02', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-03', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-04', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-05', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-06', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-07', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-08', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-09', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-10', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-11', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-12', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-13', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-14', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-15', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-16', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-17', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-18', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-19', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-20', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-21', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-22', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-23', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-24', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-25', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-26', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-27', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-28', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-29', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-11-30', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-01', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-02', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-03', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-04', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-05', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-06', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-07', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-08', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-09', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-10', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-11', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-12', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-13', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-14', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-15', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-16', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-17', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-18', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-19', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-20', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-21', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-22', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-23', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-24', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-25', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-26', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-27', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-28', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-29', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-30', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2026-12-31', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-01', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-02', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-03', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-04', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-05', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-06', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-07', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-08', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-09', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-10', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-11', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-12', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-13', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-14', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-15', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-16', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-17', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-18', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-19', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-20', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-21', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-22', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-23', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-24', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-25', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-26', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-27', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-28', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-29', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-30', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-01-31', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-01', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-02', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-03', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-04', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-05', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-06', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-07', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-08', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-09', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-10', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-11', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-12', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-13', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-14', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-15', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-16', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-17', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-18', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-19', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-20', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-21', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-22', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-23', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-24', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-25', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-26', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-27', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-02-28', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-01', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-02', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-03', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-04', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-05', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-06', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-07', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-08', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-09', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-10', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-11', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-12', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-13', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-14', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-15', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-16', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-17', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-18', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-19', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-20', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-21', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-22', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-23', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-24', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-25', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-26', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-27', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-28', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-29', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-30', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-03-31', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-01', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-02', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-03', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-04', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-05', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-06', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-07', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-08', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-09', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-10', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-11', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-12', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-13', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-14', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-15', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-16', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-17', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-18', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-19', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-20', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-21', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-22', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-23', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-24', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-25', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-26', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-27', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-28', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-29', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-04-30', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-01', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-02', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-03', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-04', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-05', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-06', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-07', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-08', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-09', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-10', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-11', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-12', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-13', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-14', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-15', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-16', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-17', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-18', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-19', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-20', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-21', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-22', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-23', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-24', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-25', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-26', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-27', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-28', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-29', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-30', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-05-31', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-06-01', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-06-02', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-06-03', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-06-04', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (67, '2027-06-05', 'occupied', @booking_id, '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 13, 'migration_2', '2026-06-06 14:00:00', '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-06 14:00:00', '2026-06-06 14:00:00', '2026-06-06 14:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-06 00:00:00', '2026-06-06 14:00:00', '2026-06-06 14:00:00');

-- ==================================================
-- Baris 47: wendy
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6172-ad9e9a', 40, 448, 13, 13, 
    'wendy', '2026-06-08', '2026-06-09', 'daily', 1, 1, 
    'checked_out', 300000, 300000, 'IDR', 'migration_2', @payment_type_id, '2026-06-08 02:45:00', '2026-06-08 02:45:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 300000, 'IDR', 'full', '2026-06-08 02:45:00', '2026-06-08 02:45:00', '2026-06-08 02:45:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 448, 13, '2026-06-08 02:45:00', '2026-06-08 02:45:00', 0, '2026-06-08 02:45:00', '2026-06-08 02:45:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 448, 13, '2026-06-09 01:30:00', '2026-06-09 01:30:00', 0, 0, '2026-06-08 02:45:00', '2026-06-08 02:45:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (40, '2026-06-08', 'occupied', @booking_id, '2026-06-08 02:45:00', '2026-06-08 02:45:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 13, 'migration_2', '2026-06-08 02:45:00', '2026-06-08 02:45:00', '2026-06-08 02:45:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-08 02:45:00', '2026-06-08 02:45:00', '2026-06-08 02:45:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-08 02:45:00', '2026-06-08 02:45:00', '2026-06-08 02:45:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-09 01:30:00', '2026-06-08 02:45:00', '2026-06-08 02:45:00');

-- ==================================================
-- Baris 48: Efendi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3138-9e4eb1', 47, 45, 13, 13, 
    'Efendi', '2026-06-15', '2026-06-16', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, '2026-06-15 00:00:00', '2026-06-15 00:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 277750, 'IDR', 'full', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 45, 13, '2026-06-15 00:00:00', '2026-06-15 00:00:00', 0, '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 45, 13, '2026-06-16 00:00:00', '2026-06-16 00:00:00', 0, 0, '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-06-15', 'occupied', @booking_id, '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 13, 'migration_2', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-16 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');

-- ==================================================
-- Baris 49: arif
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3422-e52515', 45, 66, 13, 13, 
    'arif', '2026-06-15', '2026-06-16', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, '2026-06-15 00:00:00', '2026-06-15 00:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 277750, 'IDR', 'full', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 66, 13, '2026-06-15 00:00:00', '2026-06-15 00:00:00', 0, '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 66, 13, '2026-06-16 00:00:00', '2026-06-16 00:00:00', 0, 0, '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-06-15', 'occupied', @booking_id, '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 13, 'migration_2', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-15 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-16 00:00:00', '2026-06-15 00:00:00', '2026-06-15 00:00:00');

-- ==================================================
-- Baris 50: Adin
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8158-cb7044', 66, 670, 13, 13, 
    'Adin', '2026-06-16', '2026-06-17', 'daily', 1, 1, 
    'checked_out', 325000, 325000, 'IDR', 'migration_2', @payment_type_id, '2026-06-16 17:00:00', '2026-06-16 17:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 328250, 'IDR', 'full', '2026-06-16 17:00:00', '2026-06-16 17:00:00', '2026-06-16 17:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 670, 13, '2026-06-16 17:00:00', '2026-06-16 17:00:00', 0, '2026-06-16 17:00:00', '2026-06-16 17:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 670, 13, '2026-06-17 16:30:00', '2026-06-17 16:30:00', 0, 0, '2026-06-16 17:00:00', '2026-06-16 17:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (66, '2026-06-16', 'occupied', @booking_id, '2026-06-16 17:00:00', '2026-06-16 17:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 13, 'migration_2', '2026-06-16 17:00:00', '2026-06-16 17:00:00', '2026-06-16 17:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-16 17:00:00', '2026-06-16 17:00:00', '2026-06-16 17:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-16 17:00:00', '2026-06-16 17:00:00', '2026-06-16 17:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-17 16:30:00', '2026-06-16 17:00:00', '2026-06-16 17:00:00');

-- ==================================================
-- Baris 51: aini
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9035-7e2c54', 41, 61, 13, 13, 
    'aini', '2026-06-16', '2026-06-17', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, '2026-06-16 00:00:00', '2026-06-16 00:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 277250, 'IDR', 'full', '2026-06-16 00:00:00', '2026-06-16 00:00:00', '2026-06-16 00:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 61, 13, '2026-06-16 00:00:00', '2026-06-16 00:00:00', 0, '2026-06-16 00:00:00', '2026-06-16 00:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 61, 13, '2026-06-17 00:00:00', '2026-06-17 00:00:00', 0, 0, '2026-06-16 00:00:00', '2026-06-16 00:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (41, '2026-06-16', 'occupied', @booking_id, '2026-06-16 00:00:00', '2026-06-16 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 13, 'migration_2', '2026-06-16 00:00:00', '2026-06-16 00:00:00', '2026-06-16 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-16 00:00:00', '2026-06-16 00:00:00', '2026-06-16 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-16 00:00:00', '2026-06-16 00:00:00', '2026-06-16 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-17 00:00:00', '2026-06-16 00:00:00', '2026-06-16 00:00:00');

-- ==================================================
-- Baris 52: ari
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4162-812601', 35, 671, 13, 13, 
    'ari', '2026-06-16', '2026-06-17', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, '2026-06-16 00:00:00', '2026-06-16 00:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 277250, 'IDR', 'full', '2026-06-16 00:00:00', '2026-06-16 00:00:00', '2026-06-16 00:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 671, 13, '2026-06-16 00:00:00', '2026-06-16 00:00:00', 0, '2026-06-16 00:00:00', '2026-06-16 00:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 671, 13, '2026-06-17 00:00:00', '2026-06-17 00:00:00', 0, 0, '2026-06-16 00:00:00', '2026-06-16 00:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (35, '2026-06-16', 'occupied', @booking_id, '2026-06-16 00:00:00', '2026-06-16 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 13, 'migration_2', '2026-06-16 00:00:00', '2026-06-16 00:00:00', '2026-06-16 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-16 00:00:00', '2026-06-16 00:00:00', '2026-06-16 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-16 00:00:00', '2026-06-16 00:00:00', '2026-06-16 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-17 00:00:00', '2026-06-16 00:00:00', '2026-06-16 00:00:00');

-- ==================================================
-- Baris 53: pras/jawaly
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9023-ef5af9', 37, 672, 13, 13, 
    'pras/jawaly', '2026-06-17', '2026-06-18', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, '2026-06-17 00:00:00', '2026-06-17 00:00:00'
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 252500, 'IDR', 'full', '2026-06-17 00:00:00', '2026-06-17 00:00:00', '2026-06-17 00:00:00');
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 672, 13, '2026-06-17 00:00:00', '2026-06-17 00:00:00', 0, '2026-06-17 00:00:00', '2026-06-17 00:00:00');
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 672, 13, '2026-06-18 00:00:00', '2026-06-18 00:00:00', 0, 0, '2026-06-17 00:00:00', '2026-06-17 00:00:00');
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (37, '2026-06-17', 'occupied', @booking_id, '2026-06-17 00:00:00', '2026-06-17 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'booking_created', 13, 'migration_2', '2026-06-17 00:00:00', '2026-06-17 00:00:00', '2026-06-17 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-17 00:00:00', '2026-06-17 00:00:00', '2026-06-17 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-17 00:00:00', '2026-06-17 00:00:00', '2026-06-17 00:00:00');
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-18 00:00:00', '2026-06-17 00:00:00', '2026-06-17 00:00:00');


COMMIT;
