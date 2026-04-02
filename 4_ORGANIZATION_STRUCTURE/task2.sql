-- Задача 2
-- Условие
--
-- Найти всех сотрудников, подчиняющихся Ивану Иванову с EmployeeID = 1, включая их подчиненных и подчиненных подчиненных, а также самого Ивана Иванова. Для каждого сотрудника вывести следующую информацию:
--
-- EmployeeID: идентификатор сотрудника.
-- Имя сотрудника.
-- Идентификатор менеджера.
-- Название отдела, к которому он принадлежит.
-- Название роли, которую он занимает.
-- Название проектов, к которым он относится (если есть, конкатенированные в одном столбце).
-- Название задач, назначенных этому сотруднику (если есть, конкатенированные в одном столбце).
-- Общее количество задач, назначенных этому сотруднику.
-- Общее количество подчиненных у каждого сотрудника (не включая подчиненных их подчиненных).
-- Если у сотрудника нет назначенных проектов или задач, отобразить NULL.

WITH RECURSIVE Subordinates AS (SELECT e.EmployeeID,
                                       e.Name,
                                       e.ManagerID,
                                       e.DepartmentID,
                                       e.RoleID
                                FROM Employees e
                                WHERE e.EmployeeID = 1

                                UNION ALL

                                SELECT e.EmployeeID,
                                       e.Name,
                                       e.ManagerID,
                                       e.DepartmentID,
                                       e.RoleID
                                FROM Employees e
                                         INNER JOIN Subordinates s ON e.ManagerID = s.EmployeeID)
SELECT s.EmployeeID,
       s.Name                                  as EmployeeName,
       s.ManagerID,
       d.DepartmentName,
       r.RoleName,
       (SELECT GROUP_CONCAT(p.ProjectName ORDER BY p.ProjectName SEPARATOR ', ')
        FROM Projects p
        WHERE p.DepartmentID = s.DepartmentID) AS ProjectNames,
       (SELECT GROUP_CONCAT(t.TaskName ORDER BY t.TaskName SEPARATOR ', ')
        FROM Tasks t
        WHERE t.AssignedTo = s.EmployeeID)     AS TaskNames,
       (SELECT COUNT(*)
        FROM Tasks t
        WHERE t.AssignedTo = s.EmployeeID)     AS TotalTasks,
       (SELECT COUNT(*)
        FROM Employees e
        WHERE e.ManagerID = s.EmployeeID)      AS TotalSubordinates
FROM Subordinates s
         LEFT JOIN Departments d ON s.DepartmentID = d.DepartmentID
         LEFT JOIN Roles r ON s.RoleID = r.RoleID
ORDER BY s.Name;
