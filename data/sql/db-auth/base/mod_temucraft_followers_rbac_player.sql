-- mod-temucraft-followers: its commands (all under .temucraft) as RBAC permissions 100650-100699. Every command is admin only by
-- default: linked to the administrator roles 192 and 1014. To give one to players, link it to 195 and 1010 here (or
-- grant it per account with .rbac account grant <account> <id>). "Temucraft: use ..." permissions are not
-- commands: they stay linked to the player roles so the items keep working.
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
(192, 100650),
(1014, 100650),
(192, 100651),
(1014, 100651),
(192, 100652),
(1014, 100652),
(192, 100653),
(1014, 100653),
(192, 100654),
(1014, 100654),
(192, 100655),
(1014, 100655);
