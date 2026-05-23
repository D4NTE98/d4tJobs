CREATE TABLE IF NOT EXISTS `d4t_job_stats` (
    `player` VARCHAR(128) NOT NULL,
    `job` VARCHAR(64) NOT NULL,
    `completed` INT NOT NULL DEFAULT 0,
    `earned` INT NOT NULL DEFAULT 0,
    `updated_at` DATETIME NOT NULL,
    PRIMARY KEY (`player`, `job`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `d4t_job_history` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `player` VARCHAR(128) NOT NULL,
    `job` VARCHAR(64) NOT NULL,
    `action` VARCHAR(64) NOT NULL,
    `amount` INT NOT NULL DEFAULT 0,
    `created_at` DATETIME NOT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_d4t_job_history_player` (`player`),
    KEY `idx_d4t_job_history_job` (`job`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
