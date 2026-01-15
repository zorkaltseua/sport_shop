-- INSERT INTO zorkalceva_02272.brand (brand_id, country, class, category, name_brand)
-- VALUES 
--  (0, 'USA', 'mass-middle', 'Clothes, Shoes', 'NIKE'),
--  (1, 'USA', 'middle', 'Mountain Equipment', 'Under Armour'),
--  (2, 'Germany', 'middle', 'Clothes, Shoes', 'Adidas'),
--  (3, 'Germany', 'mass-middle', 'Clothes, Shoes', 'Puma'),
--  (4, 'Russia', 'Premium', 'Olympic Equipment', 'Zasport'),
--  (5, 'Russia', 'mass-middle', 'Clothes, Shoes', 'Forward');

select * from zorkalceva_02272.brand

-- INSERT INTO zorkalceva_02272.client (client_id, phone, date_of_birth, first_name, last_name, patronymic)
-- VALUES 
--  (1, '8-902-100-10-01', '1998-03-25', 'Анастасия', 'Холодова', 'Александровна'),
--  (2, '8-904-510-90-20', '2001-07-13', 'Александр', 'Середкин', 'Сергеевич'),
--  (3, '8-924-602-20-60', '2005-02-18', 'Вероника', 'Озерова', 'Юрьевна')
--  (4, '8-950-140-14-40', '1989-01-31', 'Илья', 'Иванов', 'Андреевич');

SELECT * FROM zorkalceva_02272.client

-- INSERT INTO zorkalceva_02272.products (prod_id, color, size, category, gender, brand_id, price, availability)
-- VALUES 
--  (5, 'light-blue', 30, 'shorts', 'woman', 0, 1500, 50),
--  (6, 'brown', 35, 'trousers', 2, 2300, 32),
--  (7, 'black', 38, 'shoes', 'woman', 2000, 40),
--  (8, 'green', 44, 't-shirt', 'man', 1000, 20);

select * from zorkalceva_02272.products

-- INSERT INTO zorkalceva_02272.order (order_id, client_id, shop_id, issue)
-- VALUES 
--  (1, 1, 2, '2023-03-15'),
--  (2, 2, 4, '2025-09-23'),
--  (3, 3, 1, '2025-05-01'),
--  (4, 4, 5, '2023-06-29');

select * from zorkalceva_02272.order

-- INSERT INTO zorkalceva_02272.orderprod (ord_prod_id, order_id, prod_id)
-- VALUES 
--  (5, 1, 5),
--  (6, 2, 6),
--  (7, 3, 7),
--  (8, 4, 8);

select * from zorkalceva_02272.orderprod

-- INSERT INTO zorkalceva_02272.shop (shop_id, address, rating, store_area_sqm)
-- VALUES 
--  (1, 'Россия, Иркутск, Верхняя Набережная, 10', 4.2, 1000),
--  (2, 'Россия, Иркутск, Франк-Каменецкого, 13/1', 4.1, 930),
--  (3, 'Россия, Иркутск, Партизанская, 36', 3.4, 800),
--  (4, 'Россия, Ангарск, 192-й квартал, 12', 3.9, 750),
--  (5, 'Россия, Усолье-Сибирское, Ленинский Проспект, 64', 4.0, 640),
--  (6, 'Россия, Иркутск, Верхняя Набережная, 10', 4.2, 1800);

select * from zorkalceva_02272.shop