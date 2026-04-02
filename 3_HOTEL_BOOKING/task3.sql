-- Задача 3
-- Условие
--
-- Вам необходимо провести анализ данных о бронированиях в отелях и определить предпочтения клиентов по типу отелей. Для этого выполните следующие шаги:
--
-- Категоризация отелей.
-- Определите категорию каждого отеля на основе средней стоимости номера:
--
-- «Дешевый»: средняя стоимость менее 175 долларов.
-- «Средний»: средняя стоимость от 175 до 300 долларов.
-- «Дорогой»: средняя стоимость более 300 долларов.
-- Анализ предпочтений клиентов.
-- Для каждого клиента определите предпочитаемый тип отеля на основании условия ниже:
--
-- Если у клиента есть хотя бы один «дорогой» отель, присвойте ему категорию «дорогой».
-- Если у клиента нет «дорогих» отелей, но есть хотя бы один «средний», присвойте ему категорию «средний».
-- Если у клиента нет «дорогих» и «средних» отелей, но есть «дешевые», присвойте ему категорию предпочитаемых отелей «дешевый».
-- Вывод информации.
-- Выведите для каждого клиента следующую информацию:
--
-- ID_customer: уникальный идентификатор клиента.
-- name: имя клиента.
-- preferred_hotel_type: предпочитаемый тип отеля.
-- visited_hotels: список уникальных отелей, которые посетил клиент.
-- Сортировка результатов.
-- Отсортируйте клиентов так, чтобы сначала шли клиенты с «дешевыми» отелями, затем со «средними» и в конце — с «дорогими».

WITH HotelCategory AS (SELECT h.ID_hotel,
                              h.name  AS hotel_name,
                              CASE
                                  WHEN AVG(r.price) < 175 THEN 'Дешевый'
                                  WHEN AVG(r.price) BETWEEN 175 AND 300 THEN 'Средний'
                                  ELSE 'Дорогой'
                                  END AS category
                       FROM Hotel h
                                JOIN Room r ON h.ID_hotel = r.ID_hotel
                       GROUP BY h.ID_hotel, h.name),
     CustomerHotels AS (SELECT c.ID_customer,
                               c.name                                                                     AS customer_name,
                               GROUP_CONCAT(DISTINCT hc.hotel_name ORDER BY hc.hotel_name SEPARATOR ', ') AS visited_hotels,
                               MAX(CASE
                                       WHEN hc.category = 'Дорогой' THEN 3
                                       WHEN hc.category = 'Средний' THEN 2
                                       WHEN hc.category = 'Дешевый' THEN 1
                                       ELSE 0 END)                                                        AS max_category_priority
                        FROM Customer c
                                 JOIN Booking b ON c.ID_customer = b.ID_customer
                                 JOIN Room r ON b.ID_room = r.ID_room
                                 JOIN HotelCategory hc ON r.ID_hotel = hc.ID_hotel
                        GROUP BY c.ID_customer, c.name)
SELECT ID_customer,
       customer_name AS name,
       CASE max_category_priority
           WHEN 3 THEN 'Дорогой'
           WHEN 2 THEN 'Средний'
           WHEN 1 THEN 'Дешевый'
           END       AS preferred_hotel_type,
       visited_hotels
FROM CustomerHotels
ORDER BY max_category_priority ASC;
