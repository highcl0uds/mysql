-- Задача 3
-- Условие
--
-- Найти всех сотрудников, которые занимают роль менеджера и имеют подчиненных (то есть число подчиненных больше 0). Для каждого такого сотрудника вывести следующую информацию:
--
-- EmployeeID: идентификатор сотрудника.
-- Имя сотрудника.
-- Идентификатор менеджера.
-- Название отдела, к которому он принадлежит.
-- Название роли, которую он занимает.
-- Название проектов, к которым он относится (если есть, конкатенированные в одном столбце).
-- Название задач, назначенных этому сотруднику (если есть, конкатенированные в одном столбце).
-- Общее количество подчиненных у каждого сотрудника (включая их подчиненных).
-- Если у сотрудника нет назначенных проектов или задач, отобразить NULL.

WITH RECURSIVE AllSubordinates AS (SELECT EmployeeID AS ManagerID,
                                          EmployeeID AS SubordinateID
                                   FROM Employees

                                   UNION ALL

                                   SELECT a.ManagerID,
                                          e.EmployeeID AS SubordinateID
                                   FROM Employees e
                                            INNER JOIN AllSubordinates a ON e.ManagerID = a.SubordinateID)
SELECT e.EmployeeID,
       e.Name as EmployeeName,
       e.ManagerID,
       d.DepartmentName,
       r.RoleName,
       (SELECT GROUP_CONCAT(p.ProjectName ORDER BY p.ProjectName SEPARATOR ', ')
        FROM Projects p
        WHERE p.DepartmentID = e.DepartmentID) AS ProjectNames,
       (SELECT GROUP_CONCAT(t.TaskName ORDER BY t.TaskName SEPARATOR ', ')
        FROM Tasks t
        WHERE t.AssignedTo = e.EmployeeID)     AS TaskNames,
       (SELECT COUNT(*)
        FROM AllSubordinates a
        WHERE a.ManagerID = e.EmployeeID
          AND a.SubordinateID != e.EmployeeID) AS TotalSubordinates
FROM Employees e
    JOIN Roles r
ON e.RoleID = r.RoleID
    JOIN Departments d ON e.DepartmentID = d.DepartmentID
WHERE r.RoleName = 'Менеджер'
  AND (SELECT COUNT(*)
    FROM Employees sub
    WHERE sub.ManagerID = e.EmployeeID)
    > 0
ORDER BY e.Name;
