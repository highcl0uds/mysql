-- Задача 2
-- Условие
--
-- Определить автомобиль, который имеет наименьшую среднюю позицию в гонках среди всех автомобилей, и вывести информацию об этом автомобиле, включая его класс, среднюю позицию, количество гонок, в которых он участвовал, и страну производства класса автомобиля. Если несколько автомобилей имеют одинаковую наименьшую среднюю позицию, выбрать один из них по алфавиту (по имени автомобиля).

SELECT c.name          AS car_name,
       c.class         AS car_class,
       AVG(r.position) AS average_position,
       COUNT(r.race)   AS race_count,
       cl.country      AS car_country
FROM Cars c
         JOIN Results r ON c.name = r.car
         JOIN Classes cl ON c.class = cl.class
GROUP BY c.name, c.class, cl.country
ORDER BY average_position ASC, c.name ASC LIMIT 1;

