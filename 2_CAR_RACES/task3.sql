-- Задача 3
-- Условие
--
-- Определить классы автомобилей, которые имеют наименьшую среднюю позицию в гонках, и вывести информацию о каждом автомобиле из этих классов, включая его имя, среднюю позицию, количество гонок, в которых он участвовал, страну производства класса автомобиля, а также общее количество гонок, в которых участвовали автомобили этих классов. Если несколько классов имеют одинаковую среднюю позицию, выбрать все из них.

WITH ClassAvg AS (SELECT c.class,
                         AVG(r.position) AS avg_position
                  FROM Cars c
                           JOIN Results r ON c.name = r.car
                  GROUP BY c.class),
     MinClass AS (SELECT class
                  FROM ClassAvg
                  WHERE avg_position = (SELECT MIN(avg_position) FROM ClassAvg)),
     ClassRaceCount AS (SELECT c.class, COUNT(r.race) AS total_races
                        FROM Cars c
                                 JOIN Results r ON c.name = r.car
                        WHERE c.class IN (SELECT class FROM MinClass)
                        GROUP BY c.class)
SELECT c.name          AS car_name,
       c.class         AS car_class,
       AVG(r.position) AS average_position,
       COUNT(r.race)   AS race_count,
       cl.country      AS car_country,
       crc.total_races
FROM Cars c
         JOIN Results r ON c.name = r.car
         JOIN Classes cl ON c.class = cl.class
         JOIN ClassRaceCount crc ON c.class = crc.class
WHERE c.class IN (SELECT class FROM MinClass)
GROUP BY c.name, c.class, cl.country, crc.total_races
ORDER BY c.class, c.name;

