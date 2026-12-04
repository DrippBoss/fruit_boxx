-- ============================================================================
-- FRUITBOXX Quick-Commerce Database Schema (MySQL 8.0+)
-- ============================================================================

CREATE DATABASE IF NOT EXISTS fruitboxx
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE fruitboxx;

-- ----------------------------------------------------------------------------
-- 1. Categories (Citrus / Vitamin C, Exotic, Seasonal Hand-Pick, Mixtures)
-- ----------------------------------------------------------------------------
CREATE TABLE categories (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  slug VARCHAR(64) NOT NULL UNIQUE,
  name VARCHAR(100) NOT NULL,
  description VARCHAR(255) DEFAULT NULL,
  badge_bg_class VARCHAR(64) NOT NULL DEFAULT 'bg-light-primary',
  badge_text_class VARCHAR(64) NOT NULL DEFAULT 'text-light-on-primary',
  sort_order TINYINT UNSIGNED NOT NULL DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 2. Cold-Hubs (Micro-fulfillment / Dark Stores for 10-15 min delivery)
-- ----------------------------------------------------------------------------
CREATE TABLE cold_hubs (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(32) NOT NULL UNIQUE,
  name VARCHAR(120) NOT NULL,
  address_line VARCHAR(255) NOT NULL,
  latitude DECIMAL(10, 7) DEFAULT NULL,
  longitude DECIMAL(10, 7) DEFAULT NULL,
  base_eta_mins TINYINT UNSIGNED NOT NULL DEFAULT 12,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 3. Curated Fruit Boxes
-- ----------------------------------------------------------------------------
CREATE TABLE boxes (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  category_id INT UNSIGNED NOT NULL,
  hub_id INT UNSIGNED NOT NULL,
  slug VARCHAR(120) NOT NULL UNIQUE,
  name VARCHAR(150) NOT NULL,
  tagline VARCHAR(255) NOT NULL,
  description TEXT,
  net_weight_grams INT UNSIGNED NOT NULL,
  price DECIMAL(10, 2) NOT NULL,
  eta_mins TINYINT UNSIGNED NOT NULL DEFAULT 12,
  rating DECIMAL(3, 2) NOT NULL DEFAULT 4.80,
  review_count INT UNSIGNED NOT NULL DEFAULT 0,
  stock_qty INT UNSIGNED NOT NULL DEFAULT 0,
  is_featured BOOLEAN NOT NULL DEFAULT FALSE,
  is_customizable BOOLEAN NOT NULL DEFAULT TRUE,
  image_url TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_boxes_category FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT,
  CONSTRAINT fk_boxes_hub FOREIGN KEY (hub_id) REFERENCES cold_hubs(id) ON DELETE RESTRICT,
  INDEX idx_boxes_category (category_id),
  INDEX idx_boxes_featured (is_featured)
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 4. Individual Fruits Catalog (Used inside curated boxes & custom hand-picks)
-- ----------------------------------------------------------------------------
CREATE TABLE fruits (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  origin_note VARCHAR(120) DEFAULT NULL,
  season_tag ENUM('citrus', 'exotic', 'seasonal', 'berry', 'all-season') NOT NULL DEFAULT 'all-season',
  vitamin_c_mg_per_100g SMALLINT UNSIGNED DEFAULT NULL,
  unit_weight_grams SMALLINT UNSIGNED NOT NULL DEFAULT 150,
  unit_price DECIMAL(10, 2) NOT NULL DEFAULT 1.50,
  icon_name VARCHAR(64) NOT NULL DEFAULT 'nutrition',
  in_stock BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 5. Box Items (What's Inside Each Curated Box)
-- ----------------------------------------------------------------------------
CREATE TABLE box_items (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  box_id INT UNSIGNED NOT NULL,
  fruit_id INT UNSIGNED NOT NULL,
  quantity_pieces TINYINT UNSIGNED NOT NULL DEFAULT 1,
  total_grams SMALLINT UNSIGNED NOT NULL,
  CONSTRAINT fk_box_items_box FOREIGN KEY (box_id) REFERENCES boxes(id) ON DELETE CASCADE,
  CONSTRAINT fk_box_items_fruit FOREIGN KEY (fruit_id) REFERENCES fruits(id) ON DELETE RESTRICT,
  UNIQUE KEY uq_box_fruit (box_id, fruit_id)
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 6. Users & Saved Delivery Addresses
-- ----------------------------------------------------------------------------
CREATE TABLE users (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL,
  email VARCHAR(190) UNIQUE DEFAULT NULL,
  phone VARCHAR(30) UNIQUE NOT NULL,
  password_hash VARCHAR(255) DEFAULT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE user_addresses (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT UNSIGNED NOT NULL,
  label VARCHAR(64) NOT NULL DEFAULT 'Home',
  street_address VARCHAR(255) NOT NULL,
  delivery_notes VARCHAR(255) DEFAULT NULL,
  is_default BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_addresses_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 7. Orders & Order Items (Supports Priority/Standard Express Delivery)
-- ----------------------------------------------------------------------------
CREATE TABLE orders (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  order_number VARCHAR(32) NOT NULL UNIQUE,
  user_id BIGINT UNSIGNED DEFAULT NULL,
  hub_id INT UNSIGNED NOT NULL,
  delivery_address VARCHAR(255) NOT NULL,
  delivery_notes VARCHAR(255) DEFAULT NULL,
  delivery_speed ENUM('priority', 'standard') NOT NULL DEFAULT 'priority',
  delivery_fee DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
  payment_method ENUM('upi', 'card', 'cod', 'netbanking') NOT NULL DEFAULT 'upi',
  payment_status ENUM('pending', 'paid', 'failed', 'refunded') NOT NULL DEFAULT 'pending',
  order_status ENUM('placed', 'packing', 'out_for_delivery', 'delivered', 'cancelled') NOT NULL DEFAULT 'placed',
  subtotal DECIMAL(10, 2) NOT NULL,
  total_amount DECIMAL(10, 2) NOT NULL,
  estimated_mins TINYINT UNSIGNED NOT NULL DEFAULT 12,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_orders_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
  CONSTRAINT fk_orders_hub FOREIGN KEY (hub_id) REFERENCES cold_hubs(id) ON DELETE RESTRICT,
  INDEX idx_orders_status (order_status),
  INDEX idx_orders_created (created_at)
) ENGINE=InnoDB;

CREATE TABLE order_items (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  order_id BIGINT UNSIGNED NOT NULL,
  box_id INT UNSIGNED DEFAULT NULL,
  item_title VARCHAR(150) NOT NULL,
  quantity TINYINT UNSIGNED NOT NULL DEFAULT 1,
  unit_price DECIMAL(10, 2) NOT NULL,
  line_total DECIMAL(10, 2) NOT NULL,
  is_custom_box BOOLEAN NOT NULL DEFAULT FALSE,
  CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
  CONSTRAINT fk_order_items_box FOREIGN KEY (box_id) REFERENCES boxes(id) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE custom_order_box_items (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  order_item_id BIGINT UNSIGNED NOT NULL,
  fruit_id INT UNSIGNED NOT NULL,
  quantity_pieces TINYINT UNSIGNED NOT NULL DEFAULT 1,
  CONSTRAINT fk_custom_box_order_item FOREIGN KEY (order_item_id) REFERENCES order_items(id) ON DELETE CASCADE,
  CONSTRAINT fk_custom_box_fruit FOREIGN KEY (fruit_id) REFERENCES fruits(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ============================================================================
-- Seed Data for FRUITBOXX
-- ============================================================================

INSERT INTO categories (slug, name, description, badge_bg_class, badge_text_class, sort_order) VALUES
('exotic', 'Exotic', 'Rare tropical & imported hand-picked fruits', 'bg-light-tertiary', 'text-light-on-tertiary', 1),
('vitamin-c', 'Vitamin C Loaded', 'Only citrus fruits loaded with natural Vitamin C', 'bg-light-secondary', 'text-light-on-secondary', 2),
('seasonal', 'Seasonal', 'Hand-picked portion of peak-season orchard fruits', 'bg-light-primary', 'text-light-on-primary', 3),
('mixtures', 'Fruit Mixtures', 'Balanced everyday fruit medleys', 'bg-light-surface-container-high', 'text-light-on-surface', 4);

INSERT INTO cold_hubs (code, name, address_line, base_eta_mins) VALUES
('HUB-04', 'Cold-Hub #4 (Indiranagar)', '42, 100 Feet Rd, Indiranagar, Bengaluru', 12),
('HUB-07', 'Cold-Hub #7 (Koramangala)', '80 Feet Rd, Koramangala 4th Block, Bengaluru', 10);

INSERT INTO fruits (name, origin_note, season_tag, vitamin_c_mg_per_100g, unit_weight_grams, unit_price, icon_name) VALUES
('Ratnagiri Alphonso Mangoes', 'Tree-ripened · Maharashtra', 'exotic', 36, 210, 90.00, 'nutrition'),
('Pink Pitaya Dragonfruit', 'Vibrant magenta flesh · Gujarat', 'exotic', 21, 350, 140.00, 'spa'),
('Purple Passionfruit', 'Aromatic & tart-sweet · Coorg', 'exotic', 30, 58, 45.00, 'sunny'),
('Sweet Rambutan', 'Juicy & chilled · Kerala', 'exotic', 40, 33, 25.00, 'eco'),
('Nagpur Santra & Blood Orange', 'Rich Vitamin C · Maharashtra', 'citrus', 53, 180, 40.00, 'wb_sunny'),
('Golden Kiwi', 'Tangy Vitamin C powerhouse', 'citrus', 161, 95, 55.00, 'nutrition'),
('Ruby Red Grapefruit', 'Crisp & zesty citrus', 'citrus', 34, 280, 75.00, 'wb_sunny'),
('Sweet Mosambi & Kinnow', 'Fragrant & juicy', 'citrus', 45, 85, 35.00, 'eco'),
('Himachal Honeycrisp Apple', 'Hand-picked orchard crisp', 'seasonal', 5, 220, 65.00, 'eco'),
('Kashmiri Babugosha Pear', 'Juicy & floral crunch', 'seasonal', 4, 240, 70.00, 'nutrition'),
('Poona Anjeer (Figs)', 'Velvety seasonal harvest', 'seasonal', 2, 55, 35.00, 'spa'),
('Mahabaleshwar Strawberries', 'Sweet hand-sorted berries', 'berry', 59, 250, 120.00, 'favorite'),
('Fresh Blueberries', 'Antioxidant-rich cluster', 'berry', 10, 150, 140.00, 'favorite'),
('Muzaffarpur Sweet Lychee', 'Chilled & fragrant · Bihar', 'exotic', 72, 25, 20.00, 'spa');

INSERT INTO boxes (category_id, hub_id, slug, name, tagline, description, net_weight_grams, price, eta_mins, rating, review_count, stock_qty, is_featured, image_url) VALUES
(1, 1, 'tropical-sunset-box', 'Tropical Sunset Box', 'Mango, dragonfruit, passionfruit & rambutan', 'A vibrant crate of 13 hand-selected exotic fruits picked at dawn and dispatched chilled.', 1200, 549.00, 12, 4.90, 342, 24, TRUE, 'https://lh3.googleusercontent.com/aida/ALJJyrCgZY7AGrzpTOLrYawKkb9XwJF6VDRRZ13QgYKY5DUBwwhlFqxV70hUcxw30K16ygnYDc2R5Ig8dNHR8Esa9apWNspadChwwD0L4hGKUEyi33NbtRTAQ86gxT0XvrH2qwzFcgJUExOXUji96nyMAtEWSRn08-BYrlVzPXAyp-qWMNmFmCiz6KUr9WI4hP-vVjYqKUg8meVvg-wCpygTTNsmaY5CH5ikmTOS7vcjphjAeBqijSLUifwU5XTuUWU'),
(2, 2, 'citrus-immunity-box', 'Citrus Immunity Box', 'Nagpur orange, kiwi, mosambi, grapefruit', 'Only citrus fruits loaded with natural Vitamin C for daily immunity without bulk.', 1400, 399.00, 10, 4.85, 218, 30, FALSE, 'https://lh3.googleusercontent.com/aida/ALJJyrDX3_rpntRrAAs76VdmqlKLqe104m0YoOLTB8ew_4P9B4dKWjhA896oEGr_KlxARfrcJbgHW5O0SCIH1gZpKbarqfc_969Whgxlr_Q3VgRfKzkmBWIYT0kNLGByRpAadNPXAD4l3uuDGIqhklH860V2ZkPVwT6l_T1qlfdLPSCM6uBtKiOc0Td9mqehWsHv9nqrH4ErcQoDGDS8WlqrMlJpyTsabxkFbhfnqIutwyLoW0H9PDcG6Ixrqrh26so'),
(3, 1, 'autumn-orchard-crisp', 'Himalayan Orchard Crisp', 'Himachal apple, Nashik pear, figs', 'A curated hand-picked portion of seasonal orchard favorites—just the right amount to enjoy fresh.', 1500, 449.00, 12, 4.80, 164, 18, FALSE, 'https://lh3.googleusercontent.com/aida/ALJJyrD2cgDXg2VnsEcQZzX--X6Cny0NYIiwGGqwRNqwLwIO0DuQr7lOCIg4Qk_E0NTLe9hF5qZaVSXew7vwp86RsujFMNukcGbO1c8J6e8F3aHw06vk3j5DNf2VnMU_SNk-ypXzLYvUCBZwFOsWIxW_VQAgbZ-thUvoHbXg4ygA-kULtjWGryWOqq5sLYPC56GwK1itk1QKDKWIQvpdx4s4_ZBeJqKd059tTp1t4C5Wal0AhmOoaY947gBi9PE-sg'),
(4, 1, 'berry-melon-medley', 'Berry & Melon Medley', 'Mahabaleshwar strawberries, blueberries, melon', 'Light, ready-to-eat fruit mixture curated for snacking and breakfast bowls.', 800, 349.00, 12, 4.75, 129, 22, FALSE, 'https://lh3.googleusercontent.com/aida/ALJJyrBx2L-N9SbRT-z1j_w98eaFK89xI2xVAlhi-4kEa_FCEkpNHbzUtsyF4MwhCjfkg2bLUXn6rJPT26kiMuiJAXQbpILkik1tDA5ic0cZqgDUR77tnOji8FoChDm4IgCPhLZA5UAoys7DhSa8Ln9UEskkIY-OxAkHpCvrvmA8bf2Ek93gQUNBZj-XIh8GUkBmLmTH8pKQw_oul-XYArS4-K-eb6NOcWBPSPW5sB5z6pfAvGV5CkGW-NDPDA'),
(1, 1, 'dragonfruit-lychee-crate', 'Dragonfruit & Lychee Crate', 'Pink pitaya, Muzaffarpur lychee, starfruit', 'Chilled exotic crate featuring sweet lychee and vibrant pink dragonfruit.', 1000, 599.00, 15, 4.92, 95, 14, FALSE, 'https://lh3.googleusercontent.com/aida/ALJJyrCQjiLswkf-1maZ0indqY305lZVkYjuRimBf7mCME-7aEnxINpcGRakJqaNhdm48VtdxMmHxWjZ7XWOYR1mGQ6jtuKlaRTctu6Xd1wdPPF0R5WeP7RQlw4Qw64bshHsxVPZXJiENmbUROhmCk7ItcbGV8TNuIFY75hN6YBgLKhZzmUeCJAJHcPAGc4FZw5auq6-nyWLI3irSLu68gbI3__Qy6OS3dfwD3XhdRXIsh5LZc-RqoVphddIzianX6hoei4');

INSERT INTO box_items (box_id, fruit_id, quantity_pieces, total_grams) VALUES
(1, 1, 2, 420),
(1, 2, 1, 350),
(1, 3, 4, 230),
(1, 4, 6, 200),
(2, 5, 3, 540),
(2, 6, 3, 285),
(2, 7, 1, 280),
(2, 8, 3, 255),
(3, 9, 2, 440),
(3, 10, 2, 480),
(3, 11, 5, 275),
(4, 12, 1, 250),
(4, 13, 1, 150),
(5, 2, 2, 700),
(5, 14, 10, 250);
