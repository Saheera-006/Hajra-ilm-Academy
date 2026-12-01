-- Keep the original archive entries and their reference codes.
-- Older entries do not have the identifiers recorded by newer resets.
ALTER TABLE test_batch_payment_archive
  ADD COLUMN payment_id BIGINT NULL,
  ADD COLUMN batch_id BIGINT NULL,
  ADD COLUMN enrollment_id BIGINT NULL,
  ADD COLUMN user_id BIGINT NULL,
  ADD COLUMN created_at TIMESTAMP NULL DEFAULT NULL;
