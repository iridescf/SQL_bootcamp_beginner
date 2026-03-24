COMMENT ON TABLE person_discounts IS 'Таблица содержит персональные скидки, в зависимости от количетсва заказов.';
COMMENT ON COLUMN person_discounts.id IS 'идентификационный номер каждой скидки.';
COMMENT ON COLUMN person_discounts.person_id IS 'идентификационный номер клиента, указывает какому клиенту предостаяляется скидка.Не может быть NULL.';
COMMENT ON COLUMN person_discounts.pizzeria_id IS 'идентификационный номер пиццерии, указывает в какой пицерии предостаяляется скидка. Не может быть NULL.';
COMMENT ON COLUMN person_discounts.discount IS 'Размер скидки клиента в опрделенной пицерии, в процентах. Значение по умолчанию 0. Может быть в диапазоне от 0 до 100%';