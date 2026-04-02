-- Задача 4
-- Условие
--
-- Определить, какие автомобили имеют среднюю позицию лучше (меньше) средней позиции всех автомобилей в своем классе (то есть автомобилей в классе должно быть минимум два, чтобы выбрать один из них). Вывести информацию об этих автомобилях, включая их имя, класс, среднюю позицию, количество гонок, в которых они участвовали, и страну производства класса автомобиля. Также отсортировать результаты по классу и затем по средней позиции в порядке возрастания.

WITH CarAvg AS (SELECT c.name,
                       c.class,
                       AVG(r.position) AS avg_position,
                       COUNT(r.race)   AS race_count
                FROM Cars c
                         JOIN Results r ON c.name = r.car
                GROUP BY c.name, c.class),
     ClassAvg AS (SELECT c.class,
                         AVG(r.position)        AS class_avg,
                         COUNT(DISTINCT c.name) AS car_count
                  FROM Cars c
                           JOIN Results r ON c.name = r.car
                  GROUP BY c.class
                  HAVING car_count >= 2)
SELECT ca.name         AS car_name,
       ca.class        AS car_class,
       ca.avg_position AS average_position,
       ca.race_count,
       cl.country      AS car_country
FROM CarAvg ca
         JOIN ClassAvg ca2 ON ca.class = ca2.class
         JOIN Classes cl ON ca.class = cl.class
WHERE ca.avg_position < ca2.class_avg
ORDER BY ca.class, ca.avg_position;

