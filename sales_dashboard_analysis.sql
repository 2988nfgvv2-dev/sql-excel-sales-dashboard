-- Создание таблицы продаж
CREATE TABLE sales (
    id INTEGER,
    city TEXT,
    category TEXT,
    product_name TEXT,
    revenue INTEGER
);

-- Добавление данных
INSERT INTO sales VALUES
(1, 'Москва', 'Электроника', 'Наушники', 8000),
(2, 'СПб', 'Одежда', 'Худи', 3500),
(3, 'Казань', 'Дом', 'Лампа', 5000),
(4, 'Москва', 'Красота', 'Крем', 4200),
(5, 'Екатеринбург', 'Электроника', 'Мышка', 6000),
(6, 'Новосибирск', 'Одежда', 'Джинсы', 7000),
(7, 'СПб', 'Дом', 'Стул', 4500),
(8, 'Москва', 'Электроника', 'Клавиатура', 9000),
(9, 'Казань', 'Красота', 'Шампунь', 3200),
(10, 'Москва', 'Дом', 'Стол', 12000);

-- Общая выручка
SELECT SUM(revenue) AS total_revenue
FROM sales;

-- Средняя выручка
SELECT AVG(revenue) AS average_revenue
FROM sales;

-- Выручка по категориям
SELECT category,
SUM(revenue) AS revenue
FROM sales
GROUP BY category
ORDER BY revenue DESC;

-- Выручка по городам
SELECT city,
SUM(revenue) AS revenue
FROM sales
GROUP BY city
ORDER BY revenue DESC;

-- Топ товаров по выручке
SELECT product_name,
revenue
FROM sales
ORDER BY revenue DESC;

-- Заказы с выручкой больше 5000
SELECT *
FROM sales
WHERE revenue > 5000;
