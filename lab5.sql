-- --Создаю триггерную функцию для удаления связанных записей
-- --Пример: при удалении клиента — удаляем его заказы.

-- CREATE OR REPLACE FUNCTION zorkalceva_02272.del_ord_if_del_client()
-- RETURNS TRIGGER
-- LANGUAGE plpgsql
-- AS $$
-- BEGIN
-- --удаление записи из orderprod
-- DELETE FROM zorkalceva_02272.orderprod
--     WHERE order_id IN(
-- 	SELECT order_id
-- 	FROM zorkalceva_02272.order
-- 	WHERE client_id = OLD.client_id
-- );
--     -- Удаляем заказы клиента
--     DELETE FROM zorkalceva_02272.order
--     WHERE client_id = OLD.client_id;

--     RETURN OLD;
-- END;
-- $$;

-- --создание триггера на таблицу клиента
-- CREATE TRIGGER trg_del_client_cascade
-- AFTER DELETE ON zorkalceva_02272.client
-- FOR EACH ROW
-- EXECUTE FUNCTION zorkalceva_02272.del_ord_if_del_client();

-- --Создаю таблицу-журнал
-- CREATE TABLE zorkalceva_02272.audit_log (
--     audit_id BIGSERIAL PRIMARY KEY,
--     table_name VARCHAR(255) NOT NULL,
--     operation_type VARCHAR(10) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
--     old_data JSONB,
--     new_data JSONB,
--     changed_at TIMESTAMP DEFAULT NOW(),
--     changed_by VARCHAR(255) DEFAULT CURRENT_USER
-- );


-- --Создаю общую функцию аудита
-- CREATE OR REPLACE FUNCTION zorkalceva_02272.log_changes()
-- RETURNS TRIGGER
-- LANGUAGE plpgsql
-- AS $$
-- DECLARE
--     v_old_data JSONB;
--     v_new_data JSONB;
-- BEGIN
--     -- Собираю данные до изменения (для UPDATE и DELETE)
--     IF TG_OP = 'UPDATE' OR TG_OP = 'DELETE' THEN
--         v_old_data := to_jsonb(OLD);
--     END IF;

--     -- Собираю данные после изменения (для INSERT и UPDATE)
--     IF TG_OP = 'INSERT' OR TG_OP = 'UPDATE' THEN
--         v_new_data := to_jsonb(NEW);
--     END IF;

--     -- Вставляю в журнал
--     INSERT INTO zorkalceva_02272.audit_log (
--         table_name,
--         operation_type,
--         old_data,
--         new_data,
--         changed_at,
--         changed_by
--     )
--     VALUES (
--         TG_TABLE_NAME,
--         TG_OP,
--         v_old_data,
--         v_new_data,
--         NOW(),
--         CURRENT_USER
--     );

--     RETURN NEW;
-- END;
-- $$;


-- --создаю триггеры для таблиц
-- --Для таблицы client
-- CREATE TRIGGER trg_client_audit
-- AFTER INSERT OR UPDATE OR DELETE ON zorkalceva_02272.client
-- FOR EACH ROW
-- EXECUTE FUNCTION zorkalceva_02272.log_changes();

-- --Для таблицы brand
-- CREATE TRIGGER trg_brand_audit
-- AFTER INSERT OR UPDATE OR DELETE ON zorkalceva_02272.brand
-- FOR EACH ROW
-- EXECUTE FUNCTION zorkalceva_02272.log_changes();
-- 
-- --Для таблицы products
-- CREATE TRIGGER trg_products_audit
-- AFTER INSERT OR UPDATE OR DELETE ON zorkalceva_02272.products
-- FOR EACH ROW
-- EXECUTE FUNCTION zorkalceva_02272.log_changes();

-- --Для таблицы order
-- CREATE TRIGGER trg_order_audit
-- AFTER INSERT OR UPDATE OR DELETE ON zorkalceva_02272.order
-- FOR EACH ROW
-- EXECUTE FUNCTION zorkalceva_02272.log_changes();

-- --Для таблицы orderprod
-- CREATE TRIGGER trg_orderprod_audit
-- AFTER INSERT OR UPDATE OR DELETE ON zorkalceva_02272.orderprod
-- FOR EACH ROW
-- EXECUTE FUNCTION zorkalceva_02272.log_changes();

-- INSERT INTO zorkalceva_02272.client (
--     client_id, phone, date_of_birth, first_name, last_name, patronymic
-- )
-- VALUES (
--     1234567, '89026548723', '2003-05-24', 'Иван', 'Гвоздев', 'Валерьевич');

-- UPDATE zorkalceva_02272.client
-- SET first_name = 'Иван (обновлён)'
-- WHERE client_id = 1234567;

-- DELETE FROM zorkalceva_02272.client
-- WHERE client_id = 1234567;

SELECT * FROM zorkalceva_02272.audit_log
ORDER BY changed_at DESC;