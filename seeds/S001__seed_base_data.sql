-- ============================================================================
-- SEED 01: MASSA DE DADOS BASE (CURADA PARA EXERCÍCIOS DOS MÓDULOS 01 A 06)
-- Pré-requisito: Ter executado suas migrations V001 a V004 no schema 'shop'
-- ============================================================================

SET search_path TO shop, public;

-- Limpeza segura e idempotente antes de popular
TRUNCATE TABLE product_reviews, order_items, orders, products, categories, customers RESTART IDENTITY CASCADE;

-- 1. Clientes (8 clientes, incluindo clientes sem pedidos para treinar LEFT JOIN)
INSERT INTO customers (id, name, email, city, state, tier, is_active, created_at) VALUES
(1, 'Ben Carter',      'ben@email.com',    'São Paulo',      'SP', 'gold',     TRUE,  '2024-01-10 09:00:00'),
(2, 'Ava Silva',       'ava@email.com',    'Porto Alegre',   'RS', 'vip',      TRUE,  '2024-01-15 14:30:00'),
(3, 'Dan Oliveira',    'dan@email.com',    'Curitiba',       'PR', 'silver',   TRUE,  '2024-02-01 11:15:00'),
(4, 'Mia Santos',      'mia@email.com',    'Rio de Janeiro', 'RJ', 'standard', TRUE,  '2024-02-20 16:45:00'),
(5, 'Leo Costa',       'leo@email.com',    'Belo Horizonte', 'MG', 'gold',     TRUE,  '2024-03-05 10:20:00'),
(6, 'Zoe Pereira',     'zoe@email.com',    'Florianópolis',  'SC', 'standard', TRUE,  '2024-03-18 18:00:00'),
(7, 'Noah Almeida',    'noah@email.com',   'Porto Alegre',   'RS', 'silver',   FALSE, '2024-04-02 08:50:00'),
(8, 'Chloe Rodrigues', 'chloe@email.com',  'São Paulo',      'SP', 'standard', TRUE,  '2024-04-12 13:10:00');

SELECT setval('customers_id_seq', 10);

-- 2. Categorias (hierarquia com parent_id para treinar Recursive CTEs)
INSERT INTO categories (id, name, parent_id) VALUES
(1, 'Eletrônicos',        NULL),
(2, 'Informática',        1),
(3, 'Notebooks',          2),
(4, 'Periféricos',        2),
(5, 'Áudio e Vídeo',      1),
(6, 'Casa e Escritório',  NULL),
(7, 'Cadeiras',           6),
(8, 'Iluminação',         6);

SELECT setval('categories_id_seq', 10);

-- 3. Produtos (inclui coluna cost NOT NULL, metadata JSONB e produto sem estoque/vendas)
INSERT INTO products (id, sku, name, category_id, price, cost, stock_qty, metadata) VALUES
(1,  'NB-PRO-15',  'Notebook Pro 15',          3, 6500.00, 4800.00, 12, '{"brand": "TechCore", "ram_gb": 16, "tags": ["trabalho", "performance"]}'),
(2,  'NB-AIR-13',  'Notebook Ultra Air 13',    3, 5200.00, 3900.00,  8, '{"brand": "TechCore", "ram_gb": 8,  "tags": ["portatil", "leve"]}'),
(3,  'MS-ERG-01',  'Mouse Ergonômico Sem Fio', 4,  250.00,  120.00, 45, '{"brand": "ClickPro", "dpi": 4000,  "tags": ["ergonomia", "wireless"]}'),
(4,  'KB-MEC-RGB', 'Teclado Mecânico RGB',     4,  480.00,  260.00, 30, '{"brand": "ClickPro", "switch": "brown", "tags": ["mecanico", "gamer"]}'),
(5,  'MN-4K-27',   'Monitor 27" 4K IPS',       2, 2400.00, 1750.00, 15, '{"brand": "VisionMax", "hz": 144,   "tags": ["4k", "ips"]}'),
(6,  'HD-ANC-02',  'Headset Noise Cancelling', 5,  890.00,  510.00, 22, '{"brand": "SoundWave", "wireless": true, "tags": ["anc", "bluetooth"]}'),
(7,  'WB-4K-PRO',  'Webcam 4K Studio',         5,  620.00,  340.00, 18, '{"brand": "VisionMax", "fps": 60,   "tags": ["streaming", "reuniao"]}'),
(8,  'CD-ERG-PRO', 'Cadeira Ergonômica Mesh',  7, 1850.00, 1100.00,  6, '{"brand": "ComfortSeat", "max_kg": 150, "tags": ["escritorio", "lombar"]}'),
(9,  'LM-LED-01',  'Luminária de Mesa LED',    8,  180.00,   85.00, 50, '{"brand": "Lumina", "kelvin": 5000, "tags": ["led", "mesa"]}'),
(10, 'DK-USB-C',   'Dock Station USB-C 11x1',  4,  420.00,  210.00,  0, '{"brand": "TechCore", "ports": 11,  "tags": ["usbc", "hub"]}');

SELECT setval('products_id_seq', 15);

-- 4. Pedidos (IDs 101 a 118, incluindo customer, discount, coupon_code e created_at)
INSERT INTO orders (id, customer_id, customer, status, total_amount, discount, coupon_code, created_at) VALUES
(101, 1, 'Ben',   'delivered', 6750.00, 250.00, 'BEMVINDO', '2024-05-01 10:00:00'),
(102, 2, 'Ava',   'delivered', 5200.00,   0.00, NULL,       '2024-05-02 11:20:00'),
(103, 3, 'Dan',   'delivered',  730.00,  20.00, 'PIX10',    '2024-05-03 14:05:00'),
(104, 1, 'Ben',   'delivered', 2400.00,   0.00, NULL,       '2024-05-05 09:40:00'),
(105, 4, 'Mia',   'delivered', 1070.00,  50.00, 'MAIO50',   '2024-05-06 16:10:00'),
(106, 2, 'Ava',   'delivered', 1850.00,   0.00, NULL,       '2024-05-08 17:30:00'),
(107, 5, 'Leo',   'cancelled', 6500.00,   0.00, NULL,       '2024-05-10 12:00:00'),
(108, 3, 'Dan',   'delivered',  620.00,   0.00, NULL,       '2024-05-12 15:45:00'),
(109, 1, 'Ben',   'delivered',  480.00,   0.00, NULL,       '2024-05-14 10:15:00'),
(110, 6, 'Zoe',   'delivered',  430.00,  20.00, 'PIX10',    '2024-05-15 19:20:00'),
(111, 2, 'Ava',   'shipped',   3290.00, 100.00, 'VIP100',   '2024-05-18 08:30:00'),
(112, 4, 'Mia',   'delivered',  250.00,   0.00, NULL,       '2024-05-20 13:50:00'),
(113, 5, 'Leo',   'delivered', 2030.00,   0.00, NULL,       '2024-05-22 11:10:00'),
(114, 1, 'Ben',   'paid',       890.00,   0.00, NULL,       '2024-05-24 14:00:00'),
(115, 2, 'Ava',   'delivered',  660.00,  40.00, 'VIP40',    '2024-05-25 16:40:00'),
(116, 3, 'Dan',   'shipped',   2400.00,   0.00, NULL,       '2024-05-27 09:05:00'),
(117, 2, 'Ava',   'paid',      5450.00, 150.00, 'VIP150',   '2024-05-28 18:15:00'),
(118, 1, 'Ben',   'pending',   1850.00,   0.00, NULL,       '2024-05-29 20:00:00');

SELECT setval('orders_id_seq', 120);

-- 5. Itens dos Pedidos
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(101, 1, 1, 6500.00),
(101, 3, 1,  250.00),
(102, 2, 1, 5200.00),
(103, 3, 1,  250.00),
(103, 4, 1,  480.00),
(104, 5, 1, 2400.00),
(105, 6, 1,  890.00),
(105, 9, 1,  180.00),
(106, 8, 1, 1850.00),
(107, 1, 1, 6500.00),
(108, 7, 1,  620.00),
(109, 4, 1,  480.00),
(110, 3, 1,  250.00),
(110, 9, 1,  180.00),
(111, 5, 1, 2400.00),
(111, 6, 1,  890.00),
(112, 3, 1,  250.00),
(113, 8, 1, 1850.00),
(113, 9, 1,  180.00),
(114, 6, 1,  890.00),
(115, 4, 1,  480.00),
(115, 9, 1,  180.00),
(116, 5, 1, 2400.00),
(117, 2, 1, 5200.00),
(117, 3, 1,  250.00),
(118, 8, 1, 1850.00);

-- 6. Avaliações de Produtos (inclui comment NULL para treinar COALESCE / IS NULL)
INSERT INTO product_reviews (product_id, customer_id, rating, comment, created_at) VALUES
(1, 1, 5, 'Excelente desempenho para compilar código e rodar containers.', '2024-05-05 12:00:00'),
(2, 2, 5, 'Muito leve e bateria dura o dia inteiro.',                       '2024-05-06 09:30:00'),
(3, 1, 4, 'Confortável, mas poderia ter mais botões laterais.',            '2024-05-07 14:15:00'),
(3, 3, 5, NULL,                                                            '2024-05-08 10:00:00'),
(4, 3, 4, 'Ótimo switch tátil, iluminação bem forte.',                     '2024-05-09 16:40:00'),
(5, 1, 5, 'Qualidade de imagem absurda em 4K.',                            '2024-05-10 11:20:00'),
(6, 4, 3, 'Cancelamento de ruído bom, mas aperta um pouco após 3 horas.',  '2024-05-12 18:05:00'),
(8, 2, 5, 'Salvou minha coluna trabalhando de home office.',               '2024-05-15 15:00:00'),
(9, 6, 4, NULL,                                                            '2024-05-18 20:10:00');
