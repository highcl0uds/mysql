-- Задача 5
-- Условие
--
-- Определить, какие классы автомобилей имеют наибольшее количество автомобилей с низкой средней позицией (больше 3.0) и вывести информацию о каждом автомобиле из этих классов, включая его имя, класс, среднюю позицию, количество гонок, в которых он участвовал, страну производства класса автомобиля, а также общее количество гонок для каждого класса. Отсортировать результаты по количеству автомобилей с низкой средней позицией.

SELECT c.name          AS car_name,
       c.class         AS car_class,
       AVG(r.position) AS average_position,
       COUNT(r.race)   AS race_count,
       cl.country      AS car_country,
       total.total_races,
       low.low_position_count
FROM Cars c
         JOIN Classes cl ON c.class = cl.class
         LEFT JOIN Results r ON c.name = r.car
         JOIN (SELECT c.class, COUNT(DISTINCT r.race) AS total_races
               FROM Cars c
                        LEFT JOIN Results r ON c.name = r.car
               GROUP BY c.class) AS total ON total.class = c.class
         JOIN (SELECT c.class, COUNT(*) AS low_position_count
               FROM Cars c
                        JOIN Results r ON c.name = r.car
               GROUP BY c.class
               HAVING AVG(r.position) > 3.0) AS low ON low.class = c.class
GROUP BY c.name, c.class, cl.country, total.total_races, low.low_position_count
HAVING AVG(r.position) > 3.0
ORDER BY low.low_position_count DESC;

