-- E-signature requests table (includes the secure signing token columns).
-- IF NOT EXISTS keeps this safe if the table was already created some other way.
-- NOTE: if `esign_requests` already exists WITHOUT `sign_token` / `sign_token_expires`,
-- add those two columns manually (see the ALTER statements at the bottom).
CREATE TABLE IF NOT EXISTS `esign_requests` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `document_id` INTEGER NULL,
    `matter_id` INTEGER NULL,
    `client_id` INTEGER NULL,
    `signer_name` VARCHAR(255) NOT NULL,
    `signer_email` VARCHAR(255) NOT NULL,
    `title` VARCHAR(255) NOT NULL,
    `provider` VARCHAR(50) NOT NULL DEFAULT 'native',
    `status` VARCHAR(50) NOT NULL DEFAULT 'pending',
    `external_id` VARCHAR(255) NULL,
    `sign_token` VARCHAR(64) NULL,
    `sign_token_expires` DATETIME(3) NULL,
    `signature_url` TEXT NULL,
    `signed_at` DATETIME(3) NULL,
    `created_by` INTEGER NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updated_at` DATETIME(3) NOT NULL,

    UNIQUE INDEX `esign_requests_sign_token_key`(`sign_token`),
    INDEX `idx_esign_matter`(`matter_id`),
    INDEX `idx_esign_status`(`status`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Only if the table already existed without the token columns:
-- ALTER TABLE `esign_requests` ADD COLUMN `sign_token` VARCHAR(64) NULL, ADD COLUMN `sign_token_expires` DATETIME(3) NULL;
-- CREATE UNIQUE INDEX `esign_requests_sign_token_key` ON `esign_requests`(`sign_token`);
