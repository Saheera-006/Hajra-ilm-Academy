-- Extend the original V21 archive without changing its checksum or existing records.
SET @archive_ddl = IF(EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema=DATABASE() AND table_name='test_batch_payment_archive' AND column_name='payment_id'), 'SELECT 1', 'ALTER TABLE test_batch_payment_archive ADD COLUMN payment_id BIGINT NULL');
PREPARE archive_stmt FROM @archive_ddl;
EXECUTE archive_stmt;
DEALLOCATE PREPARE archive_stmt;

SET @archive_ddl = IF(EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema=DATABASE() AND table_name='test_batch_payment_archive' AND column_name='batch_id'), 'SELECT 1', 'ALTER TABLE test_batch_payment_archive ADD COLUMN batch_id BIGINT NULL');
PREPARE archive_stmt FROM @archive_ddl;
EXECUTE archive_stmt;
DEALLOCATE PREPARE archive_stmt;

SET @archive_ddl = IF(EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema=DATABASE() AND table_name='test_batch_payment_archive' AND column_name='enrollment_id'), 'SELECT 1', 'ALTER TABLE test_batch_payment_archive ADD COLUMN enrollment_id BIGINT NULL');
PREPARE archive_stmt FROM @archive_ddl;
EXECUTE archive_stmt;
DEALLOCATE PREPARE archive_stmt;

SET @archive_ddl = IF(EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema=DATABASE() AND table_name='test_batch_payment_archive' AND column_name='user_id'), 'SELECT 1', 'ALTER TABLE test_batch_payment_archive ADD COLUMN user_id BIGINT NULL');
PREPARE archive_stmt FROM @archive_ddl;
EXECUTE archive_stmt;
DEALLOCATE PREPARE archive_stmt;

SET @archive_ddl = IF(EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema=DATABASE() AND table_name='test_batch_payment_archive' AND column_name='created_at'), 'SELECT 1', 'ALTER TABLE test_batch_payment_archive ADD COLUMN created_at TIMESTAMP NULL');
PREPARE archive_stmt FROM @archive_ddl;
EXECUTE archive_stmt;
DEALLOCATE PREPARE archive_stmt;

