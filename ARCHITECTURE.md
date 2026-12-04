# FRUITBOXX Architecture

## 1. Frontend (`public/`)
Built with **HTML5, CSS3, Tailwind CSS, and Vanilla JS**:
- `public/index.html` — Quick-commerce home feed with live search, category filtering (`Vitamin C Loaded`, `Exotic`, `Seasonal Hand-Pick`, `Fruit Mixtures`), and floating checkout bar.
- `public/box.html` — Dynamic box detail page (`?slug=...`) showing *"What's Inside the Box"*, stock hub, delivery ETA, and quantity selector.
- `public/checkout.html` — Express checkout with `Priority (12 min)` vs `Standard (25 min)` delivery speed, `+/-` cart controls, and one-tap payment selection.
- `public/assets/js/app.js` — Client-side catalog & `localStorage` cart store (`fruitboxx_cart_v1`), structured so `BOXES` can be swapped to `fetch('/api/boxes')`.

## 2. Database (`database/schema.sql`)
**MySQL 8.0+** schema designed for quick-commerce custom fruit boxes:
- `categories` & `cold_hubs` — Supports citrus/exotic/seasonal categorization and micro-fulfillment dispatch hubs.
- `boxes`, `fruits`, & `box_items` — Stores curated crates and the exact fruit breakdown (pieces & grams) inside each box.
- `users`, `user_addresses`, `orders`, `order_items`, & `custom_order_box_items` — Supports both curated boxes and hand-picked custom fruit boxes, plus delivery speed (`priority` / `standard`) and order status tracking.

## 3. Node.js + PM2 Cluster Layer (`ecosystem.config.js`)
Using **Node.js** with **PM2 in cluster mode** (`exec_mode: 'cluster'`, `instances: 'max'`) is ideal for:
- Serving the `public/` static frontend and REST/JSON APIs (`/api/boxes`, `/api/orders`) across all CPU cores with zero-downtime reloads (`pm2 reload ecosystem.config.js`).
- Handling real-time quick-commerce features such as live order-status updates (`placed` → `packing` → `out_for_delivery` → `delivered`) via SSE/WebSockets.
- Connecting to MySQL via a connection pool (`mysql2/promise`) so concurrent cluster workers share connections efficiently.
