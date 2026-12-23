-- Дополнительная проверка CRUD без сохранения тестовой записи
BEGIN;
INSERT INTO skills(name) VALUES ('SQL-test-' || txid_current()) RETURNING *;
SELECT * FROM skills WHERE name = 'SQL-test-' || txid_current();
UPDATE skills SET name = 'SQL-demo-' || txid_current()
WHERE name = 'SQL-test-' || txid_current() RETURNING *;
DELETE FROM skills WHERE name = 'SQL-demo-' || txid_current() RETURNING *;
ROLLBACK;

-- Ограничения периодов и составной индекс
SELECT conname, pg_get_constraintdef(oid) FROM pg_constraint
WHERE contype = 'x' AND conrelid IN ('memberships'::regclass,'headman_assignments'::regclass);
SELECT indexdef FROM pg_indexes WHERE indexname = 'sessions_offering_date';
EXPLAIN ANALYZE SELECT title FROM sessions WHERE offering_id = 1 AND starts_at >= msk_today();
