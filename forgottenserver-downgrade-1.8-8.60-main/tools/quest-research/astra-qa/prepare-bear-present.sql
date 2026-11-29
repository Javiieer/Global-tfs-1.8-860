-- Set @qa_account_name to an existing dedicated account in the isolated database.
-- The characters must be fresh because successful claims persist per player.
START TRANSACTION;
SET @account = (SELECT id FROM accounts WHERE name = @qa_account_name);
INSERT INTO players
    (name, account_id, group_id, level, experience, health, healthmax, town_id, posx, posy, posz, cap, skill_sword, skill_shielding)
VALUES
    ('Rook Bear Walker', @account, 1, 8, 4200, 185, 185, 6, 32095, 32138, 7, 600, 45, 35),
    ('Rook Gift Cargo', @account, 1, 8, 4200, 185, 185, 6, 32103, 32196, 7, 115, 10, 10);

INSERT INTO player_items (player_id, pid, sid, itemtype, count, attributes)
SELECT p.id, kit.slot, 100 + kit.slot, kit.item, 1, ''
FROM players p
JOIN (
    SELECT 3 AS slot, 2854 AS item UNION ALL SELECT 1, 3367 UNION ALL SELECT 4, 3361
    UNION ALL SELECT 5, 3430 UNION ALL SELECT 6, 3300 UNION ALL SELECT 7, 3362 UNION ALL SELECT 8, 3552
) kit
WHERE p.account_id = @account AND p.name = 'Rook Bear Walker';

INSERT INTO player_items (player_id, pid, sid, itemtype, count, attributes)
SELECT p.id, 103, kit.sid, kit.item, kit.qty, ''
FROM players p
JOIN (
    SELECT 201 AS sid, 3003 AS item, 1 AS qty UNION ALL SELECT 202, 3456, 1 UNION ALL SELECT 203, 7876, 24
) kit
WHERE p.account_id = @account AND p.name = 'Rook Bear Walker';

INSERT INTO player_items (player_id, pid, sid, itemtype, count, attributes)
SELECT p.id, kit.parent, kit.sid, kit.item, 1, ''
FROM players p
JOIN (
    SELECT 3 AS parent, 103 AS sid, 2854 AS item UNION ALL SELECT 5, 105, 3430 UNION ALL SELECT 103, 200, 2856
) kit
WHERE p.account_id = @account AND p.name = 'Rook Gift Cargo';
COMMIT;
