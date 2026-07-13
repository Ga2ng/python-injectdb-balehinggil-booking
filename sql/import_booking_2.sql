START TRANSACTION;

-- ==================================================
-- Baris 2: Alicia Yenny
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1715-f57b54', 18, 474, 15, 15, 
    'Alicia Yenny', '2026-06-29', '2026-07-29', 'monthly', 1, 30, 
    'checked_in', 1600000, 1600000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 1600000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 474, 15, '2026-06-29 00:00:00', '2026-06-29 00:00:00', 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-06-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-06-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (18, '2026-07-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 3: Rifki
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7714-9631bf', 44, 399, 15, 15, 
    'Rifki', '2026-06-29', '2026-06-30', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-29 23:54:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 399, 15, '2026-06-29 23:54:00', '2026-06-29 23:54:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 399, 15, '2026-06-30 00:12:00', '2026-06-30 00:12:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (44, '2026-06-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-29 23:54:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-29 23:54:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-29 23:54:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-29 23:54:00', NOW(), NOW());

-- ==================================================
-- Baris 4: Nabilah Martha Putri
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5331-d6f82b', 38, 11, 15, 15, 
    'Nabilah Martha Putri', '2026-06-26', '2026-06-27', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-06-26 23:10:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 11, 15, '2026-06-26 23:10:00', '2026-06-26 23:10:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 11, 15, '2026-06-27 21:00:00', '2026-06-27 21:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (38, '2026-06-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-26 23:10:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-26 23:10:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-26 23:10:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-26 23:10:00', NOW(), NOW());

-- ==================================================
-- Baris 5: Weny Auliya
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7197-4f4baa', 3, 22, 15, 15, 
    'Weny Auliya', '2026-06-26', '2026-06-27', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-06-26 01:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 22, 15, '2026-06-26 01:00:00', '2026-06-26 01:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 22, 15, '2026-06-27 00:30:00', '2026-06-27 00:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (3, '2026-06-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-26 01:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-26 01:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-26 01:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-26 01:00:00', NOW(), NOW());

-- ==================================================
-- Baris 6: Farida
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8334-b56434', 15, 475, 15, 15, 
    'Farida', '2026-06-25', '2026-06-26', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-25 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 475, 15, '2026-06-25 00:00:00', '2026-06-25 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 475, 15, '2026-06-26 00:00:00', '2026-06-26 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (15, '2026-06-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-25 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-25 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-25 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-25 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 7: Hadiansyah
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3774-324c27', 21, 476, 15, 15, 
    'Hadiansyah', '2026-06-24', '2026-06-25', 'daily', 1, 1, 
    'checked_out', 450000, 450000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 450000, 'IDR', 'full', '2026-06-24 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 476, 15, '2026-06-24 00:00:00', '2026-06-24 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 476, 15, '2026-06-25 00:00:00', '2026-06-25 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (21, '2026-06-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-24 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-24 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-24 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-24 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 8: Jihan Umaira
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4861-bc2663', 51, 110, 15, 15, 
    'Jihan Umaira', '2026-06-17', '2026-06-27', 'daily', 1, 10, 
    'checked_out', 2940000, 2940000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 2940000, 'IDR', 'full', '2026-06-17 20:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 110, 15, '2026-06-17 20:30:00', '2026-06-17 20:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 110, 15, '2026-06-27 20:30:00', '2026-06-27 20:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (51, '2026-06-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (51, '2026-06-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (51, '2026-06-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (51, '2026-06-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (51, '2026-06-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (51, '2026-06-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (51, '2026-06-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (51, '2026-06-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (51, '2026-06-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (51, '2026-06-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-17 20:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-17 20:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-17 20:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-17 20:30:00', NOW(), NOW());

-- ==================================================
-- Baris 9: I Nyoman Sudarsana
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1093-84c2a9', 39, 75, 15, 15, 
    'I Nyoman Sudarsana', '2026-06-18', '2026-07-18', 'monthly', 1, 30, 
    'checked_in', 3000000, 3000000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 3000000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 75, 15, '2026-06-18 00:00:00', '2026-06-18 00:00:00', 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-06-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (39, '2026-07-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 10: Achmad Ranov
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5211-1a80bb', 34, 58, 15, 15, 
    'Achmad Ranov', '2026-06-08', '2026-06-09', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-08 08:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 58, 15, '2026-06-08 08:00:00', '2026-06-08 08:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 58, 15, '2026-06-09 06:00:00', '2026-06-09 06:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (34, '2026-06-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-08 08:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-08 08:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-08 08:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-08 08:00:00', NOW(), NOW());

-- ==================================================
-- Baris 11: Indira Fitri Wahyuni
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4227-be6ab4', 47, 303, 15, 15, 
    'Indira Fitri Wahyuni', '2026-01-09', '2026-01-12', 'daily', 1, 3, 
    'checked_out', 825000, 825000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 825000, 'IDR', 'full', '2026-01-09 08:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 303, 15, '2026-01-09 08:00:00', '2026-01-09 08:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 303, 15, '2026-01-12 08:00:00', '2026-01-12 08:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-01-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-01-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-01-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-01-09 08:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-01-09 08:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-01-09 08:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-01-09 08:00:00', NOW(), NOW());

-- ==================================================
-- Baris 13: Rafi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7927-d217e3', 35, 47, 15, 15, 
    'Rafi', '2026-06-13', '2026-06-14', 'daily', 1, 1, 
    'checked_out', 325000, 325000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 325000, 'IDR', 'full', '2026-06-13 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 47, 15, '2026-06-13 00:00:00', '2026-06-13 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 47, 15, '2026-06-14 00:00:00', '2026-06-14 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (35, '2026-06-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-13 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-13 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-13 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-13 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 14: BERNADETHA
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1062-466124', 11, 477, 15, 15, 
    'BERNADETHA', '2026-06-13', '2026-06-14', 'daily', 1, 1, 
    'checked_out', 525000, 525000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 525000, 'IDR', 'full', '2026-06-13 13:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 477, 15, '2026-06-13 13:30:00', '2026-06-13 13:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 477, 15, '2026-06-14 13:30:00', '2026-06-14 13:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (11, '2026-06-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-13 13:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-13 13:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-13 13:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-13 13:30:00', NOW(), NOW());

-- ==================================================
-- Baris 15: Wahyuni
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4892-0b83e6', 15, 478, 15, 15, 
    'Wahyuni', '2026-06-14', '2026-06-15', 'daily', 1, 1, 
    'checked_out', 300000, 300000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 300000, 'IDR', 'full', '2026-06-14 00:37:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 478, 15, '2026-06-14 00:37:00', '2026-06-14 00:37:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 478, 15, '2026-06-15 00:00:00', '2026-06-15 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (15, '2026-06-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-14 00:37:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-14 00:37:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-14 00:37:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-14 00:37:00', NOW(), NOW());

-- ==================================================
-- Baris 16: ADRIAN PRATAMA
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5411-53bfc1', 40, 479, 15, 15, 
    'ADRIAN PRATAMA', '2026-06-14', '2026-06-15', 'daily', 1, 1, 
    'checked_out', 300000, 300000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 300000, 'IDR', 'full', '2026-06-14 01:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 479, 15, '2026-06-14 01:00:00', '2026-06-14 01:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 479, 15, '2026-06-15 01:00:00', '2026-06-15 01:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (40, '2026-06-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-14 01:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-14 01:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-14 01:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-14 01:00:00', NOW(), NOW());

-- ==================================================
-- Baris 17: jihan Umaira
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3988-cc0847', 3, 110, 15, 15, 
    'jihan Umaira', '2026-06-17', '2026-06-18', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-06-17 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 110, 15, '2026-06-17 00:00:00', '2026-06-17 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 110, 15, '2026-06-18 00:00:00', '2026-06-18 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (3, '2026-06-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-17 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-17 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-17 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-17 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 18: Abdullah
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2716-59f8f1', 42, 408, 15, 15, 
    'Abdullah', '2026-06-18', '2026-06-19', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-06-18 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 408, 15, '2026-06-18 00:00:00', '2026-06-18 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 408, 15, '2026-06-19 00:00:00', '2026-06-19 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-18 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-18 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-18 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-18 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 19: Farah
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2296-c3f136', 15, 480, 15, 15, 
    'Farah', '2026-06-19', '2026-06-20', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-19 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 480, 15, '2026-06-19 00:00:00', '2026-06-19 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 480, 15, '2026-06-20 00:00:00', '2026-06-20 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (15, '2026-06-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-19 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-19 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-19 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-19 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 20: Agus DP
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5774-90e394', 15, 481, 15, 15, 
    'Agus DP', '2026-06-20', '2026-06-21', 'daily', 1, 1, 
    'checked_out', 1000000, 1000000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 1000000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 481, 15, '2026-06-20 00:00:00', '2026-06-20 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 481, 15, '2026-06-21 00:00:00', '2026-06-21 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (15, '2026-06-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 21: Wahyu
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6355-3fb6af', 34, 385, 15, 15, 
    'Wahyu', '2026-06-19', '2026-06-20', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-19 02:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 385, 15, '2026-06-19 02:00:00', '2026-06-19 02:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 385, 15, '2026-06-20 02:00:00', '2026-06-20 02:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (34, '2026-06-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-19 02:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-19 02:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-19 02:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-19 02:00:00', NOW(), NOW());

-- ==================================================
-- Baris 22: jihan Umaira
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2015-676ffb', 10, 110, 15, 15, 
    'jihan Umaira', '2026-06-23', '2026-06-24', 'daily', 1, 1, 
    'checked_out', 450000, 450000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 450000, 'IDR', 'full', '2026-06-23 20:15:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 110, 15, '2026-06-23 20:15:00', '2026-06-23 20:15:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 110, 15, '2026-06-24 08:20:00', '2026-06-24 08:20:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (10, '2026-06-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-23 20:15:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-23 20:15:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-23 20:15:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-23 20:15:00', NOW(), NOW());

-- ==================================================
-- Baris 23: Dito
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4108-4d7b8a', 34, 326, 15, 15, 
    'Dito', '2026-06-04', '2026-06-05', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-04 19:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 326, 15, '2026-06-04 19:00:00', '2026-06-04 19:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 326, 15, '2026-06-05 19:00:00', '2026-06-05 19:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (34, '2026-06-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-04 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-04 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-04 19:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-04 19:00:00', NOW(), NOW());

-- ==================================================
-- Baris 24: Donny
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9647-b9eaeb', 51, 482, 15, 15, 
    'Donny', '2026-06-06', '2026-06-07', 'daily', 1, 1, 
    'checked_out', 525000, 525000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 525000, 'IDR', 'full', '2026-06-06 23:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 482, 15, '2026-06-06 23:00:00', '2026-06-06 23:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 482, 15, '2026-06-07 23:00:00', '2026-06-07 23:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (51, '2026-06-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-06 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-06 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-06 23:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-06 23:00:00', NOW(), NOW());

-- ==================================================
-- Baris 25: Gafani
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9039-4fb421', 49, 483, 15, 15, 
    'Gafani', '2026-06-06', '2026-06-07', 'daily', 1, 1, 
    'checked_out', 325000, 325000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 325000, 'IDR', 'full', '2026-06-06 23:27:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 483, 15, '2026-06-06 23:27:00', '2026-06-06 23:27:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 483, 15, '2026-06-07 23:30:00', '2026-06-07 23:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (49, '2026-06-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-06 23:27:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-06 23:27:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-06 23:27:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-06 23:27:00', NOW(), NOW());

-- ==================================================
-- Baris 26: Weny Auliya
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2063-86c555', 43, 44, 15, 15, 
    'Weny Auliya', '2026-06-07', '2026-06-08', 'daily', 1, 1, 
    'checked_out', 325000, 325000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 325000, 'IDR', 'full', '2026-06-07 01:23:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 44, 15, '2026-06-07 01:23:00', '2026-06-07 01:23:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 44, 15, '2026-06-08 01:23:00', '2026-06-08 01:23:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (43, '2026-06-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-07 01:23:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-07 01:23:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-07 01:23:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-07 01:23:00', NOW(), NOW());

-- ==================================================
-- Baris 27: Firza
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1344-9b5593', 45, 48, 14, 14, 
    'Firza', '2026-06-02', '2026-06-03', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-06-02 22:40:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 48, 14, '2026-06-02 22:40:00', '2026-06-02 22:40:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 48, 14, '2026-06-03 18:41:00', '2026-06-03 18:41:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-06-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration_2', '2026-06-02 22:40:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-02 22:40:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-02 22:40:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-02 22:40:00', NOW(), NOW());

-- ==================================================
-- Baris 28: Amir
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3077-9fc3bb', 59, 440, 14, 14, 
    'Amir', '2026-06-06', '2026-07-06', 'monthly', 1, 30, 
    'checked_in', 3000000, 3000000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 3000000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 440, 14, '2026-06-06 00:00:00', '2026-06-06 00:00:00', 0, NOW(), NOW());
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
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-06-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-07-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-07-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-07-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-07-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (59, '2026-07-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 29: Sekar
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8286-e7a6b1', 40, 484, 14, 14, 
    'Sekar', '2026-06-15', '2026-06-16', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 484, 14, '2026-06-15 00:00:00', '2026-06-15 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 484, 14, '2026-06-16 18:22:00', '2026-06-16 18:22:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (40, '2026-06-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 30: Fahrul
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1657-20ae55', 37, 15, 14, 14, 
    'Fahrul', '2026-06-30', '2026-07-01', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-30 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 15, 14, '2026-06-30 00:00:00', '2026-06-30 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 15, 14, '2026-07-01 10:02:00', '2026-07-01 10:02:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (37, '2026-06-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration_2', '2026-06-30 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-30 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-30 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-30 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 31: siti rohmania
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-7967-60440d', 44, 485, 14, 14, 
    'siti rohmania', '2026-06-15', '2026-06-16', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 252500, 'IDR', 'full', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 485, 14, '2026-06-15 00:00:00', '2026-06-15 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 485, 14, '2026-06-16 00:00:00', '2026-06-16 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (44, '2026-06-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 32: Siti Sungeati
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6396-b66937', 29, 463, 14, 14, 
    'Siti Sungeati', '2026-06-15', '2026-06-16', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 252500, 'IDR', 'full', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 463, 14, '2026-06-15 00:00:00', '2026-06-15 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 463, 14, '2026-06-16 18:40:00', '2026-06-16 18:40:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (29, '2026-06-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 33: saddam ex 5jm
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5295-b874a9', 42, 486, 14, 14, 
    'saddam ex 5jm', '2026-06-03', '2026-06-04', 'daily', 1, 1, 
    'checked_out', 100000, 100000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 100000, 'IDR', 'full', '2026-06-03 09:36:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 486, 14, '2026-06-03 09:36:00', '2026-06-03 09:36:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 486, 14, '2026-06-04 14:20:00', '2026-06-04 14:20:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration_2', '2026-06-03 09:36:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-03 09:36:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-03 09:36:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-03 09:36:00', NOW(), NOW());

-- ==================================================
-- Baris 34: anisa ex
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2563-315651', 35, 487, 14, 14, 
    'anisa ex', '2026-06-04', '2026-06-05', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-06-04 16:33:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 487, 14, '2026-06-04 16:33:00', '2026-06-04 16:33:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 487, 14, '2026-06-05 16:33:00', '2026-06-05 16:33:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (35, '2026-06-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration_2', '2026-06-04 16:33:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-04 16:33:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-04 16:33:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-04 16:33:00', NOW(), NOW());

-- ==================================================
-- Baris 35: anisa
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4459-68791b', 38, 98, 14, 14, 
    'anisa', '2026-06-05', '2026-06-06', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-06-05 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 98, 14, '2026-06-05 00:00:00', '2026-06-05 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 98, 14, '2026-06-06 20:54:00', '2026-06-06 20:54:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (38, '2026-06-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration_2', '2026-06-05 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-05 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-05 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-05 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 36: digdaya 2,5jm
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2523-378d55', 37, 488, 14, 14, 
    'digdaya 2,5jm', '2026-06-09', '2026-06-10', 'daily', 1, 1, 
    'checked_out', 50000, 50000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 50000, 'IDR', 'full', '2026-06-09 15:12:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 488, 14, '2026-06-09 15:12:00', '2026-06-09 15:12:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 488, 14, '2026-06-10 17:50:00', '2026-06-10 17:50:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (37, '2026-06-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration_2', '2026-06-09 15:12:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-09 15:12:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-09 15:12:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-09 15:12:00', NOW(), NOW());

-- ==================================================
-- Baris 37: arnesya/dimas
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2983-b1453a', 44, 489, 14, 14, 
    'arnesya/dimas', '2026-06-13', '2026-06-14', 'daily', 1, 1, 
    'checked_out', 300000, 300000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 300000, 'IDR', 'full', '2026-06-13 03:37:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 489, 14, '2026-06-13 03:37:00', '2026-06-13 03:37:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 489, 14, '2026-06-14 03:30:00', '2026-06-14 03:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (44, '2026-06-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration_2', '2026-06-13 03:37:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-13 03:37:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-13 03:37:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-13 03:37:00', NOW(), NOW());

-- ==================================================
-- Baris 38: runny
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3436-786781', 36, 30, 14, 14, 
    'runny', '2026-06-26', '2026-06-27', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-26 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 30, 14, '2026-06-26 00:00:00', '2026-06-26 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 30, 14, '2026-06-27 23:30:00', '2026-06-27 23:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-06-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration_2', '2026-06-26 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-26 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-26 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-26 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 39: riski
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1579-5fd5eb', 37, 490, 14, 14, 
    'riski', '2026-06-26', '2026-06-27', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-26 17:30:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 490, 14, '2026-06-26 17:30:00', '2026-06-26 17:30:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 490, 14, '2026-06-27 15:00:00', '2026-06-27 15:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (37, '2026-06-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration_2', '2026-06-26 17:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-06-26 17:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-06-26 17:30:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-06-26 17:30:00', NOW(), NOW());

-- ==================================================
-- Baris 40: hasto
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2433-2101d6', 28, 83, 14, 14, 
    'hasto', '2026-01-07', '2026-01-09', 'daily', 1, 2, 
    'checked_out', 500000, 500000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 500000, 'IDR', 'full', '2026-01-07 15:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 83, 14, '2026-01-07 15:00:00', '2026-01-07 15:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 83, 14, '2026-01-09 12:02:00', '2026-01-09 12:02:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (28, '2026-01-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (28, '2026-01-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 14, 'migration_2', '2026-01-07 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 14, 'migration_2', '2026-01-07 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 14, 'migration_2', '2026-01-07 15:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 14, 'migration_2', '2026-01-07 15:00:00', NOW(), NOW());

-- ==================================================
-- Baris 41: Rayza
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3102-eac0f6', 15, 325, 15, 15, 
    'Rayza', '2026-06-01', '2026-06-02', 'daily', 1, 1, 
    'checked_out', 300000, 300000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 300000, 'IDR', 'full', '2026-06-01 22:06:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 325, 15, '2026-06-01 22:06:00', '2026-06-01 22:06:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 325, 15, '2026-06-02 19:08:00', '2026-06-02 19:08:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (15, '2026-06-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-01 22:06:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-01 22:06:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-01 22:06:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-01 22:06:00', NOW(), NOW());

-- ==================================================
-- Baris 42: Extend Vega
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6419-d20b92', 1, 491, 15, 15, 
    'Extend Vega', '2026-06-01', '2026-06-02', 'daily', 1, 1, 
    'checked_out', 150000, 150000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 150000, 'IDR', 'full', '2026-06-01 00:13:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 491, 15, '2026-06-01 00:13:00', '2026-06-01 00:13:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 491, 15, '2026-06-02 07:42:00', '2026-06-02 07:42:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (1, '2026-06-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-01 00:13:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-01 00:13:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-01 00:13:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-01 00:13:00', NOW(), NOW());

-- ==================================================
-- Baris 43: Fahmi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8269-63b370', 27, 8, 15, 15, 
    'Fahmi', '2026-06-02', '2026-06-03', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 8, 15, '2026-06-02 00:00:00', '2026-06-02 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 8, 15, '2026-06-03 00:00:00', '2026-06-03 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (27, '2026-06-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 44: Ludfi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4081-6c7872', 36, 302, 15, 15, 
    'Ludfi', '2026-06-09', '2026-06-10', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-09 08:42:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 302, 15, '2026-06-09 08:42:00', '2026-06-09 08:42:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 302, 15, '2026-06-10 13:25:00', '2026-06-10 13:25:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-06-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-09 08:42:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-09 08:42:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-09 08:42:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-09 08:42:00', NOW(), NOW());

-- ==================================================
-- Baris 45: Rivaldi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-9277-335d01', 29, 300, 15, 15, 
    'Rivaldi', '2026-06-10', '2026-06-11', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-10 22:12:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 300, 15, '2026-06-10 22:12:00', '2026-06-10 22:12:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 300, 15, '2026-06-11 22:12:00', '2026-06-11 22:12:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (29, '2026-06-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', '2026-06-10 22:12:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', '2026-06-10 22:12:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', '2026-06-10 22:12:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 15, 'migration_2', '2026-06-10 22:12:00', NOW(), NOW());

-- ==================================================
-- Baris 46: Hanafi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8268-6694c7', 13, 20, 15, 15, 
    'Hanafi', '2026-06-05', '2026-07-05', 'monthly', 1, 30, 
    'checked_in', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 20, 15, '2026-06-05 00:00:00', '2026-06-05 00:00:00', 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-06-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-07-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-07-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-07-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (13, '2026-07-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 15, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 15, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 15, 'migration_2', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 47: Marcelino
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8040-822272', 10, 492, 17, 17, 
    'Marcelino', '2026-06-06', '2026-06-07', 'daily', 1, 1, 
    'checked_out', 425000, 425000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 425000, 'IDR', 'full', '2026-06-06 17:14:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 492, 17, '2026-06-06 17:14:00', '2026-06-06 17:14:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 492, 17, '2026-06-07 17:02:00', '2026-06-07 17:02:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (10, '2026-06-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration_2', '2026-06-06 17:14:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration_2', '2026-06-06 17:14:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration_2', '2026-06-06 17:14:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration_2', '2026-06-06 17:14:00', NOW(), NOW());

-- ==================================================
-- Baris 48: Salman
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1835-b8b73a', 36, 493, 17, 17, 
    'Salman', '2026-06-19', '2026-06-20', 'daily', 1, 1, 
    'checked_out', 25000, 25000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 25000, 'IDR', 'full', '2026-06-19 23:10:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 493, 17, '2026-06-19 23:10:00', '2026-06-19 23:10:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 493, 17, '2026-06-20 21:56:00', '2026-06-20 21:56:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-06-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration_2', '2026-06-19 23:10:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration_2', '2026-06-19 23:10:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration_2', '2026-06-19 23:10:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration_2', '2026-06-19 23:10:00', NOW(), NOW());

-- ==================================================
-- Baris 49: Zhorial
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3522-24c0c9', 44, 494, 17, 17, 
    'Zhorial', '2026-06-23', '2026-06-24', 'daily', 1, 1, 
    'checked_out', 25000, 25000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 25000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 494, 17, '2026-06-23 00:00:00', '2026-06-23 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 494, 17, '2026-06-24 00:00:00', '2026-06-24 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (44, '2026-06-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 17, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 17, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 17, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 17, 'migration_2', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 50: alen
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5483-ec9300', 20, 443, 13, 13, 
    'alen', '2026-06-03', '2026-07-03', 'monthly', 1, 30, 
    'checked_in', 3000000, 3000000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 3000000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 443, 13, '2026-06-03 00:00:00', '2026-06-03 00:00:00', 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-06-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-07-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (20, '2026-07-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 51: cindy
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6594-1c0267', 26, 353, 13, 13, 
    'cindy', '2026-05-31', '2026-06-01', 'daily', 1, 1, 
    'checked_out', 325000, 325000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 325000, 'IDR', 'full', '2026-05-31 18:15:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 353, 13, '2026-05-31 18:15:00', '2026-05-31 18:15:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 353, 13, '2026-06-01 18:15:00', '2026-06-01 18:15:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (26, '2026-05-31', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration_2', '2026-05-31 18:15:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-05-31 18:15:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-05-31 18:15:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-05-31 18:15:00', NOW(), NOW());

-- ==================================================
-- Baris 52: cindy ex
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8030-2afe47', 26, 495, 13, 13, 
    'cindy ex', '2026-06-01', '2026-06-02', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 275000, 'IDR', 'full', '2026-06-01 18:15:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 495, 13, '2026-06-01 18:15:00', '2026-06-01 18:15:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 495, 13, '2026-06-02 15:41:00', '2026-06-02 15:41:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (26, '2026-06-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration_2', '2026-06-01 18:15:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-01 18:15:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-01 18:15:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-01 18:15:00', NOW(), NOW());

-- ==================================================
-- Baris 53: nanda
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-2352-05b766', 46, 109, 13, 13, 
    'nanda', '2026-06-08', '2026-06-09', 'daily', 1, 1, 
    'checked_out', 20000, 20000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 20000, 'IDR', 'full', '2026-06-08 11:24:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 109, 13, '2026-06-08 11:24:00', '2026-06-08 11:24:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 109, 13, '2026-06-09 22:37:00', '2026-06-09 22:37:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (46, '2026-06-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration_2', '2026-06-08 11:24:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-08 11:24:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-08 11:24:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-08 11:24:00', NOW(), NOW());

-- ==================================================
-- Baris 54: Ali Dp bulanan
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5024-47daf3', 45, 496, 13, 13, 
    'Ali Dp bulanan', '2026-06-30', '2026-07-30', 'monthly', 1, 30, 
    'checked_in', 1000000, 1000000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 1000000, 'IDR', 'full', NOW(), NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 496, 13, '2026-06-30 00:00:00', '2026-06-30 00:00:00', 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-06-30', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-01', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-02', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-04', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-05', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-06', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-07', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-09', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-10', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-11', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-12', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-13', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-14', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-18', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-19', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-20', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-21', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-22', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-23', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-24', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-25', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-26', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-27', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-28', 'checked_in', @booking_id, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-07-29', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', NOW(), NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', NOW(), NOW(), NOW());

-- ==================================================
-- Baris 55: pras/jawaly
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3223-194ef5', 36, 497, 13, 13, 
    'pras/jawaly', '2026-06-03', '2026-06-04', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 250000, 'IDR', 'full', '2026-06-03 01:22:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 497, 13, '2026-06-03 01:22:00', '2026-06-03 01:22:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 497, 13, '2026-06-04 15:33:00', '2026-06-04 15:33:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (36, '2026-06-03', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration_2', '2026-06-03 01:22:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-03 01:22:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-03 01:22:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-03 01:22:00', NOW(), NOW());

-- ==================================================
-- Baris 56: wendy
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-6704-593390', 40, 448, 13, 13, 
    'wendy', '2026-06-08', '2026-06-09', 'daily', 1, 1, 
    'checked_out', 300000, 300000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 300000, 'IDR', 'full', '2026-06-08 02:45:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 448, 13, '2026-06-08 02:45:00', '2026-06-08 02:45:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 448, 13, '2026-06-09 01:30:00', '2026-06-09 01:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (40, '2026-06-08', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration_2', '2026-06-08 02:45:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-08 02:45:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-08 02:45:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-08 02:45:00', NOW(), NOW());

-- ==================================================
-- Baris 57: Efendi
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8222-aa5afc', 47, 45, 13, 13, 
    'Efendi', '2026-06-15', '2026-06-16', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 277750, 'IDR', 'full', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 45, 13, '2026-06-15 00:00:00', '2026-06-15 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 45, 13, '2026-06-16 00:00:00', '2026-06-16 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (47, '2026-06-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 58: arif
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-4795-08b84e', 45, 66, 13, 13, 
    'arif', '2026-06-15', '2026-06-16', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 277750, 'IDR', 'full', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 66, 13, '2026-06-15 00:00:00', '2026-06-15 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 66, 13, '2026-06-16 00:00:00', '2026-06-16 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (45, '2026-06-15', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-15 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 59: Adelia
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-8267-e6a636', 42, 498, 13, 13, 
    'Adelia', '2026-06-16', '2026-06-17', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 631250, 'IDR', 'full', '2026-06-16 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 498, 13, '2026-06-16 00:00:00', '2026-06-16 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 498, 13, '2026-06-17 22:13:00', '2026-06-17 22:13:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (42, '2026-06-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration_2', '2026-06-16 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-16 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-16 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-16 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 60: Adin
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-1041-331948', 66, 500, 13, 13, 
    'Adin', '2026-06-16', '2026-06-17', 'daily', 1, 1, 
    'checked_out', 325000, 325000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 328250, 'IDR', 'full', '2026-06-16 17:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 500, 13, '2026-06-16 17:00:00', '2026-06-16 17:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 500, 13, '2026-06-17 16:30:00', '2026-06-17 16:30:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (66, '2026-06-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration_2', '2026-06-16 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-16 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-16 17:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-16 17:00:00', NOW(), NOW());

-- ==================================================
-- Baris 61: aini
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-5165-4c51ce', 41, 61, 13, 13, 
    'aini', '2026-06-16', '2026-06-17', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 277250, 'IDR', 'full', '2026-06-16 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 61, 13, '2026-06-16 00:00:00', '2026-06-16 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 61, 13, '2026-06-17 00:00:00', '2026-06-17 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (41, '2026-06-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration_2', '2026-06-16 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-16 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-16 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-16 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 62: ari
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3231-d87115', 35, 499, 13, 13, 
    'ari', '2026-06-16', '2026-06-17', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 277250, 'IDR', 'full', '2026-06-16 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 499, 13, '2026-06-16 00:00:00', '2026-06-16 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 499, 13, '2026-06-17 00:00:00', '2026-06-17 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (35, '2026-06-16', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration_2', '2026-06-16 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-16 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-16 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-16 00:00:00', NOW(), NOW());

-- ==================================================
-- Baris 63: pras/jawaly
-- ==================================================
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-2026-3886-d69394', 37, 497, 13, 13, 
    'pras/jawaly', '2026-06-17', '2026-06-18', 'daily', 1, 1, 
    'checked_out', 250000, 250000, 'IDR', 'migration_2', @payment_type_id, NOW(), NOW()
);
SET @booking_id = LAST_INSERT_ID();
INSERT INTO payments (
    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at
) VALUES (@booking_id, @payment_type_id, 'cash', 252500, 'IDR', 'full', '2026-06-17 00:00:00', NOW(), NOW());
INSERT INTO checkins (
    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at
) VALUES (@booking_id, 497, 13, '2026-06-17 00:00:00', '2026-06-17 00:00:00', 0, NOW(), NOW());
INSERT INTO checkouts (
    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at
) VALUES (@booking_id, 497, 13, '2026-06-18 00:00:00', '2026-06-18 00:00:00', 0, 0, NOW(), NOW());
INSERT IGNORE INTO occupancy_snapshots (
    unit_id, date, status, booking_id, created_at, updated_at
) VALUES (37, '2026-06-17', 'checked_in', @booking_id, NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('booking', 'App\\Models\\Booking', @booking_id, 'created', 13, 'migration_2', '2026-06-17 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('payment', 'App\\Models\\Booking', @booking_id, 'payment_recorded', 13, 'migration_2', '2026-06-17 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkin', 'App\\Models\\Booking', @booking_id, 'checked_in', 13, 'migration_2', '2026-06-17 00:00:00', NOW(), NOW());
INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
VALUES ('checkout', 'App\\Models\\Booking', @booking_id, 'checked_out', 13, 'migration_2', '2026-06-17 00:00:00', NOW(), NOW());


COMMIT;
