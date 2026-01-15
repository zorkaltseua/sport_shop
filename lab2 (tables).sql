CREATE TABLE IF NOT EXISTS zorkalceva_02272.brand (
    brand_id INTEGER PRIMARY KEY,
    country VARCHAR(60),
    class VARCHAR(60),
    category VARCHAR(60),
    name_brand VARCHAR(60)
);

CREATE TABLE IF NOT EXISTS zorkalceva_02272.client (
    client_id INTEGER PRIMARY KEY,
    phone VARCHAR(60) NOT NULL,
    date_of_birth DATE NOT NULL,
    first_name VARCHAR(60) NOT NULL,
    last_name VARCHAR(60) NOT NULL,
    patronymic VARCHAR(60)
);

CREATE TABLE IF NOT EXISTS zorkalceva_02272.order (
    order_id INTEGER PRIMARY KEY,
    client_id INTEGER NOT NULL,
    shop_id INTEGER NOT NULL,
    issue DATE NOT NULL 
);

CREATE TABLE IF NOT EXISTS zorkalceva_02272.orderprod (
    ord_prod_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    prod_id INTEGER
);

CREATE TABLE IF NOT EXISTS zorkalceva_02272.products (
    prod_id INTEGER PRIMARY KEY,
    color VARCHAR(60),
    size INTEGER,
    category VARCHAR(60),
    gender VARCHAR,
    brand_id INTEGER,
    price INTEGER,
    availability INTEGER
);

CREATE TABLE zorkalceva_02272.shop (
    shop_id INTEGER PRIMARY KEY,
    address VARCHAR(150),
    rating REAL CHECK (rating >= 0 AND rating <= 5)
    store_area_sqm INTEGER
);

