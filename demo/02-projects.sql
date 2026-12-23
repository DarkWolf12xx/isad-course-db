-- 1. Сравнить до и после принятия заявки
SELECT p.title AS "Проект", r.title AS "Роль", r.capacity AS "Всего",
       count(m.user_id) AS "Занято", r.capacity - count(m.user_id) AS "Свободно"
FROM projects p JOIN project_roles r ON r.project_id = p.id
LEFT JOIN project_members m ON m.role_id = r.id
WHERE p.id = 1 GROUP BY p.id, r.id;

-- 2. Заявка и её состояние
SELECT u.name, a.status, a.message
FROM applications a JOIN users u ON u.id = a.user_id
WHERE a.role_id IN (SELECT id FROM project_roles WHERE project_id = 1);

-- 3. События по заявке
SELECT application_id, status, actor_id, created_at
FROM application_events ORDER BY id DESC LIMIT 5;
