-- 1. Занятие и задание из одного представления
SELECT item_date, source_type, title, status
FROM calendar_items WHERE offering_id = 1 ORDER BY item_date;

-- 2. После отметки преподавателем
SELECT s.title AS "Занятие", u.name AS "Студент", a.status AS "Отметка",
       t.name AS "Кто отметил"
FROM attendance a
JOIN sessions s ON s.id = a.session_id
JOIN users u ON u.id = a.student_id
JOIN users t ON t.id = a.updated_by
WHERE s.id = 1;

-- 3. История изменений отметки
SELECT u.name, h.status, h.reason, h.changed_at
FROM attendance_history h JOIN users u ON u.id = h.student_id
WHERE h.session_id = 1 ORDER BY h.id;

-- 4. Выполнить ВЕСЬ блок от BEGIN до ROLLBACK в одном соединении
BEGIN;
CALL cancel_study_session(1, 3, 'Учебный пример', NULL, 'example-cancel-session');
SELECT s.title, s.cancelled, e.action, e.detail
FROM sessions s JOIN audit_events e ON e.object_id = s.id
WHERE e.object_type = 'session' AND s.id = 1 AND e.action = 'cancel';
ROLLBACK;

-- 5. Отмена не сохранилась
SELECT title, cancelled FROM sessions WHERE id = 1;
