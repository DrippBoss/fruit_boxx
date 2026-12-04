# FRUITBOXX — Project Knowledge Base (KB)

**Project**: FRUITBOXX (Quick-Commerce Custom Fruit Box Web App)  
**Core Categories**: Citrus / Vitamin C Loaded · Exotic · Seasonal Hand-Pick · Fruit Mixtures

---

## 1. What We Have Done So Far

### A. Inspected Original Prototypes
Reviewed the attached Stitch UI prototypes in `stitch_freshfruit_express_delivery_app/`:
- `zestbox_design_system.md` (color palette, typography, spacing tokens)
- `home_fruit_boxes/code.html`
- `product_detail_tropical_sunset_box/code.html`
- `express_checkout/code.html`

### B. Designed & Built the Frontend (`public/`)
Rebranded from *ZestBox* to **FRUITBOXX**, made responsive for both mobile and desktop, and wired together with shared assets:
- `public/assets/js/tailwind-config.js` — Shared Tailwind theme (Orchard Green `#00652C`, Tangerine Zest `#A73A00`, Dragonfruit Berry `#97344A`, `Instrument Serif`, `Instrument Sans`, `Spline Sans Mono`).
- `public/assets/css/styles.css` — Icon alignment, scrollbar hiding for category chips, and card hover transitions.
- `public/assets/js/app.js` — Client-side catalog mirroring the DB seed data + `localStorage` cart (`fruitboxx_cart_v1`).
- `public/index.html` — Home feed with live search, category chip filtering, quick **Add to Box**, and floating checkout bar.
- `public/box.html` — Dynamic box detail page (`?slug=...`) displaying *"What's Inside the Box"*, Cold-Hub stock, ETA, and quantity controls.
- `public/checkout.html` — Express checkout with `Priority (12 min)` vs `Standard (25 min)` delivery speed, `+/-` cart item controls, payment method selector, and order confirmation.

### C. Designed the MySQL Database (`database/schema.sql`)
Created a normalized **MySQL 8.0+** schema with seed data:
- **Catalog & Fulfillment**: `categories`, `cold_hubs`, `boxes`, `fruits`, `box_items`
- **Customers & Orders**: `users`, `user_addresses`, `orders`, `order_items`, `custom_order_box_items`

### D. Added Node.js & PM2 Cluster Config
- `ecosystem.config.js` — PM2 cluster configuration (`instances: 'max'`, `exec_mode: 'cluster'`) targeting `./server/index.js`.
- `ARCHITECTURE.md` — High-level system overview.

---

## 2. Alternatives & Trade-offs for Each Layer

### 1. Frontend
| Current Choice | Alternative | When to Choose the Alternative |
| :--- | :--- | :--- |
| **HTML + Tailwind CDN + Vanilla JS** | **Tailwind CLI / PostCSS** | Always recommended before production—replaces the heavy runtime CDN script with a tiny compiled CSS file. |
| | **React / Next.js or Vue** | If you build complex interactive flows (e.g., drag-and-drop custom fruit box builder, live rider map, SPA routing). |
| | **PHP Templates** | If you prefer zero JS build steps and want the server to render HTML directly from MySQL. |

### 2. Backend & Process Management
| Current Choice | Alternative | When to Choose the Alternative |
| :--- | :--- | :--- |
| **Node.js (Express) + PM2 Cluster** | **Fastify (Node.js) + PM2** | Drop-in faster alternative to Express (~2x throughput) with built-in JSON schema validation. |
| | **PHP 8.2+ (Apache/Nginx + PHP-FPM)** | Simpler & cheaper on traditional shared hosting (XAMPP/Laragon locally), though less suited for WebSockets/live tracking. |
| | **Docker + Nginx** | Better for cloud portability (AWS/GCP/VPS) instead of managing PM2 directly on a host OS. |

### 3. Database
| Current Choice | Alternative | When to Choose the Alternative |
| :--- | :--- | :--- |
| **MySQL 8.0+** | **PostgreSQL (+ PostGIS)** | Better if you need geo-distance queries (matching customers to the nearest Cold-Hub) or rich `JSONB` custom box data. |
| | **SQLite** | Zero-configuration single-file database for fast local prototyping before moving to MySQL. |
| | **MongoDB** | Flexible for unstructured product catalogs, though SQL (MySQL/Postgres) is safer for atomic inventory & order transactions. |

### 4. Cart & Real-Time State
| Current Choice | Alternative | When to Choose the Alternative |
| :--- | :--- | :--- |
| **`localStorage` (`app.js`)** | **Redis + MySQL Sessions** | Required for production so prices/totals are verified server-side and carts sync across devices. |
| **Polling / Static ETA** | **Server-Sent Events (SSE) or Socket.io** | Ideal in Node.js + PM2 for pushing live order status updates (`packing → out_for_delivery → delivered`). |
