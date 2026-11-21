-- mod-temucraft-followers: its player commands (all under .temucraft) as RBAC permissions 100650-100699. Linked to the stock player
-- role 195 and the Temucraft player role 1010, so every account has them by default. To take one away, remove its
-- link here (or deny it per account with .rbac account deny <account> <id>); to give it to staff only, link it to
-- 1011-1014 instead.
DELETE FROM `rbac_linked_permissions` WHERE `linkedId` BETWEEN 100650 AND 100699;
DELETE FROM `rbac_permissions` WHERE `id` BETWEEN 100650 AND 100699;
INSERT INTO `rbac_permissions` (`id`, `name`) VALUES
(100650, 'Command: temucraft companion list'),
(100651, 'Command: temucraft companion summon'),
(100652, 'Command: temucraft companion dismiss'),
(100653, 'Command: temucraft companion role'),
(100654, 'Command: temucraft companion party'),
(100655, 'Command: temucraft follower list');
INSERT INTO `rbac_linked_permissions` (`id`, `linkedId`) VALUES
(195, 100650),
(1010, 100650),
(195, 100651),
(1010, 100651),
(195, 100652),
(1010, 100652),
(195, 100653),
(1010, 100653),
(195, 100654),
(1010, 100654),
(195, 100655),
(1010, 100655);
