INSERT INTO zorkalceva_02272.order (client_id, shop_id, issue)
SELECT 
    (SELECT client_id FROM zorkalceva_02272.client ORDER BY random() LIMIT 1),
    (SELECT shop_id FROM zorkalceva_02272.shop ORDER BY random() LIMIT 1),
    DATE '2023-01-01' + (floor(random() * 365*2))::integer -- за последние 2 года
FROM generate_series(1, 20000) s(i);

INSERT INTO zorkalceva_02272.orderprod (order_id, prod_id)
SELECT 
    (SELECT order_id FROM zorkalceva_02272.order ORDER BY random() LIMIT 1),
    (SELECT prod_id FROM zorkalceva_02272.products ORDER BY random() LIMIT 1)
FROM generate_series(1, 20000) s(i);

INSERT INTO zorkalceva_02272.client (phone, date_of_birth, first_name, last_name, patronymic)
SELECT 
    '+7' || lpad((floor(random() * 9999999999))::text, 10, '0'),
    DATE '1980-01-01' + (floor(random() * 365*30))::integer,
    (array['Иван', 'Петр', 'Алексей', 'Сергей', 'Дмитрий', 'Андрей', 'Михаил', 'Анна', 'Елена', 'Ольга'])[floor(random()*10+1)],
    (array['Иванов', 'Петров', 'Сидоров', 'Кузнецов', 'Попов', 'Смирнов', 'Васильев', 'Новиков', 'Федоров', 'Морозов'])[floor(random()*10+1)],
    (array['Иванович', 'Петрович', 'Алексеевич', 'Сергеевич', 'Дмитриевич', 'Андреевич', 'Михайлович', 'Анатольевич', 'Владимирович', ''])[floor(random()*10+1)]
FROM generate_series(1, 20000) s(i);

INSERT INTO zorkalceva_02272.shop (address, rating, store_area_sqm)
SELECT 
    'ул. Пушкина, д.' || s.i,
    round((random() * 3 + 2)::numeric, 2), 
    floor(random() * 500) + 50 
FROM generate_series(1, 10) s(i)
ON CONFLICT DO NOTHING;

INSERT INTO zorkalceva_02272.brand (country, class, category, name_brand)
SELECT 
    (array['USA', 'Germany', 'Russia'])[floor(random()*3+1)] as country,
    (array['Mass-middle', 'Middle', 'Premium'])[floor(random()*3+1)] as class,
    (array['Clothes, Shoes', 'Mountain equipment', 'Olympic equipment'])[floor(random()*3+1)] as category,
    (array['Nike', 'Under Armour', 'Adidas', 'Puma', 'Zasport', 'Forward'])[floor(random()*6+1)] as name_brand
FROM generate_series(1, 19994) s(i);

INSERT INTO zorkalceva_02272.order (client_id, shop_id, issue)
SELECT 
    (SELECT client_id FROM zorkalceva_02272.client ORDER BY random() LIMIT 1),
    (SELECT shop_id FROM zorkalceva_02272.shop ORDER BY random() LIMIT 1),
    DATE '2023-01-01' + (floor(random() * 365*2))::integer 
FROM generate_series(1, 20000) s(i);

INSERT INTO zorkalceva_02272.products (color, size, category, gender, brand_id, price, availability)
SELECT 
    (array['light-blue', 'brown', 'black', 'green'])[floor(random()*4+1)],
    floor(random() * 20) + 38,
    (array['shorts', 'shoes', 't-shirt', 'trousers'])[floor(random()*4+1)],
    (array['man', 'woman'])[floor(random()*2+1)],
    (SELECT brand_id FROM zorkalceva_02272.brand ORDER BY random() LIMIT 1),
    floor(random() * 10000) + 500,
    floor(random()*100) + 1
FROM generate_series(1, 20000) s(i);