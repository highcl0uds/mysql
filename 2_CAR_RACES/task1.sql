-- Задача 1
-- Условие
--
-- Определить, какие автомобили из каждого класса имеют наименьшую среднюю позицию в гонках, и вывести информацию о каждом таком автомобиле для данного класса, включая его класс, среднюю позицию и количество гонок, в которых он участвовал. Также отсортировать результаты по средней позиции.

SELECT t.name AS car_name, t.class as car_class, t.average_position, t.race_count
FROM (SELECT c.class,
             c.name,
             AVG(r.position) AS average_position,
             COUNT(r.race)   AS race_count
      FROM Cars c
               JOIN Results r ON c.name = r.car
      GROUP BY c.class, c.name) AS t
         JOIN (SELECT class, MIN(average_position) AS min_avg
               FROM (SELECT c.class,
                            c.name,
                            AVG(r.position) AS average_position
                     FROM Cars c
                              JOIN Results r ON c.name = r.car
                     GROUP BY c.class, c.name) AS sub
               GROUP BY class) AS m ON t.class = m.class AND t.average_position = m.min_avg
ORDER BY t.average_position;
