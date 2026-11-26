-- mod-temucraft-followers (2026-11-26): one-off cleanup of rows left by characters deleted before the character-delete hook
-- existed (rows whose character is no longer in `characters`). Re-runnable and strict-mode safe: a table that
-- isn't there (yet) is skipped. A character only unlinked (CharDelete.Method = 1) is still in `characters` and keeps
-- its rows, as with the hook.
SET @t := (SELECT COUNT(*) FROM information_schema.TABLES WHERE `TABLE_SCHEMA` = DATABASE() AND `TABLE_NAME` = 'mod_temucraft_web_order');
SET @sql := IF(@t > 0, 'DELETE x FROM `mod_temucraft_web_order` x LEFT JOIN `characters` c ON c.`guid` = x.`owner` WHERE c.`guid` IS NULL', 'DO 0');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;
