CREATE TABLE test_batch_payment_archive (
 payment_id BIGINT PRIMARY KEY, batch_id BIGINT NOT NULL, enrollment_id BIGINT NOT NULL,
 user_id BIGINT NOT NULL, provider VARCHAR(30) NOT NULL, status VARCHAR(30) NOT NULL,
 amount DECIMAL(12,2) NOT NULL, reference_code VARCHAR(80) NOT NULL,
 created_at TIMESTAMP NULL, archived_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
