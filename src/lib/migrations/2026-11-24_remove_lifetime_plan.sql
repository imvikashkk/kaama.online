-- Remove Lifetime plan (499). Deactivated, not deleted — payments/subscriptions still reference it. Safe to re-run.
BEGIN;

UPDATE plans SET is_active = false WHERE name = 'Lifetime' AND price = 499 AND duration_days = 36500;

COMMIT;

SELECT id, name, price, original_price, duration_days, is_active FROM plans ORDER BY is_active DESC, price;
