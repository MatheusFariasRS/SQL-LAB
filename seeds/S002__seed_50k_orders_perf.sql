-- ============================================================================
-- SEED 02: VOLUME DE DADOS PARA PERFORMANCE E ÍNDICES (MÓDULO 07)
-- Gera 50.000 pedidos sintéticos compatíveis com V003 e atualiza estatísticas
-- ============================================================================

SET search_path TO shop, public;

INSERT INTO orders (customer_id, customer, status, total_amount, discount, coupon_code, created_at)
SELECT
    c.id AS customer_id,
    split_part(c.name, ' ', 1) AS customer,
    (ARRAY['pending', 'paid', 'shipped', 'delivered', 'cancelled'])[FLOOR(RANDOM() * 5 + 1)::INT] AS status,
    ROUND((RANDOM() * 4500 + 50)::NUMERIC, 2) AS total_amount,
    CASE WHEN RANDOM() < 0.3 THEN ROUND((RANDOM() * 100)::NUMERIC, 2) ELSE 0.00 END AS discount,
    CASE WHEN RANDOM() < 0.3 THEN (ARRAY['PIX10', 'VIP40', 'PROMO20', 'FRETE0'])[FLOOR(RANDOM() * 4 + 1)::INT] ELSE NULL END AS coupon_code,
    TIMESTAMP '2024-01-01 00:00:00' + (RANDOM() * INTERVAL '500 days') AS created_at
FROM generate_series(1, 50000) AS g
JOIN customers c ON c.id = (FLOOR(RANDOM() * 8) + 1)::INT;

-- Atualiza as estatísticas do planejador de consultas do PostgreSQL
ANALYZE customers;
ANALYZE categories;
ANALYZE products;
ANALYZE orders;
ANALYZE order_items;
ANALYZE product_reviews;
