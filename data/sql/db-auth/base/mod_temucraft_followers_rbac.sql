-- mod-temucraft-followers: its game master commands as RBAC permissions (100601-100604). Each is linked to the
-- stock security role of its old level (194 moderator, 193 game master, 192 administrator) and to the matching
-- Temucraft GM tier (1011 Triager, 1012 Entertainer, 1014 Administrator). Grant or deny them per account with
-- .rbac account grant / deny, or link them to other roles.
DELETE FROM `rbac_linked_permissions` WHERE `linkedId` BETWEEN 100601 AND 100649;
DELETE FROM `rbac_permissions` WHERE `id` BETWEEN 100601 AND 100649;
INSERT INTO `rbac_permissions` (`id`, `name`) VALUES
(100601, 'Command: temucraft follower add'),
(100602, 'Command: temucraft follower mask'),
(100603, 'Command: temucraft missions reload'),
(100604, 'Command: temucraft missions finish');
INSERT INTO `rbac_linked_permissions` (`id`, `linkedId`) VALUES
(192, 100601),
(1014, 100601),
(192, 100602),
(1014, 100602),
(192, 100603),
(1014, 100603),
(192, 100604),
(1014, 100604);
