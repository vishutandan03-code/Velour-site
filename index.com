<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>VELOURA — Branded Jackets, Shoes & Luxury Fashion</title>
  <style>
    :root {
      --bg: #faf9f6;
      --surface: #ffffff;
      --text: #1c1917;
      --muted: #6b6661;
      --accent: #292524;
      --accent-hover: #44403c;
      --border: #e7e5e4;
      --danger: #b91c1c;
      --radius: 10px;
      --shadow: 0 12px 30px rgba(0, 0, 0, 0.08);
    }

    * { box-sizing: border-box; margin: 0; padding: 0; }
    html { scroll-behavior: smooth; }

    body {
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
      background-color: var(--bg);
      color: var(--text);
      line-height: 1.5;
      overflow-x: hidden;
    }

    body.no-scroll { overflow: hidden; }
    a { text-decoration: none; color: inherit; }
    button, input, select, textarea { font-family: inherit; font-size: 0.95rem; }

    .announcement-bar {
      background: var(--accent);
      color: #fff;
      text-align: center;
      padding: 0.6rem 1rem;
      font-size: 0.85rem;
      display: flex;
      justify-content: center;
      align-items: center;
      gap: 0.75rem;
      flex-wrap: wrap;
    }

    .coupon-btn {
      background: rgba(255, 255, 255, 0.16);
      border: 1px dashed rgba(255, 255, 255, 0.55);
      color: #fff;
      padding: 0.18rem 0.6rem;
      border-radius: 5px;
      cursor: pointer;
      font-size: 0.82rem;
      font-weight: 600;
      letter-spacing: 0.5px;
    }

    header {
      position: sticky;
      top: 0;
      z-index: 100;
      background: rgba(255, 255, 255, 0.94);
      backdrop-filter: blur(10px);
      border-bottom: 1px solid var(--border);
    }

    .nav-container {
      max-width: 1360px;
      margin: 0 auto;
      padding: 1rem 1.5rem;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 1rem;
    }

    .brand { font-size: 1.5rem; font-weight: 700; letter-spacing: 0.22em; }
    .nav-links { display: flex; gap: 1.75rem; font-size: 0.92rem; font-weight: 500; }
    .nav-actions { display: flex; align-items: center; gap: 0.75rem; }

    .icon-btn {
      background: transparent;
      border: 1px solid var(--border);
      padding: 0.5rem 0.9rem;
      border-radius: var(--radius);
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      gap: 0.45rem;
      font-weight: 500;
    }

    .bag-badge {
      background: var(--accent);
      color: #fff;
      font-size: 0.75rem;
      padding: 0.12rem 0.5rem;
      border-radius: 999px;
      font-weight: 600;
    }

    .mobile-menu-btn { display: none; }
    .mobile-nav {
      display: none;
      flex-direction: column;
      background: var(--surface);
      border-top: 1px solid var(--border);
      padding: 1rem 1.5rem;
      gap: 0.85rem;
    }
    .mobile-nav.open { display: flex; }

    .hero {
      max-width: 1360px;
      margin: 1.5rem auto;
      padding: 3.5rem 2rem;
      background: linear-gradient(135deg, #1c1917 0%, #44403c 60%, #78716c 100%);
      color: #fff;
      border-radius: 16px;
      text-align: center;
      box-shadow: var(--shadow);
    }

    .hero h1 { font-size: clamp(2rem, 5vw, 3.3rem); letter-spacing: 0.08em; margin-bottom: 0.85rem; font-weight: 600; }
    .hero p { max-width: 640px; margin: 0 auto 1.75rem; color: #e7e5e4; font-size: 1.05rem; }

    .btn-primary {
      display: inline-block;
      background: #fff;
      color: var(--text);
      padding: 0.8rem 1.85rem;
      border-radius: var(--radius);
      font-weight: 600;
      border: none;
      cursor: pointer;
    }

    .btn-dark {
      background: var(--accent);
      color: #fff;
      padding: 0.75rem 1.35rem;
      border-radius: var(--radius);
      border: none;
      font-weight: 600;
      cursor: pointer;
      width: 100%;
    }

    .shop-section { max-width: 1360px; margin: 2.5rem auto; padding: 0 1.5rem; }
    .section-header {
      display: flex;
      justify-content: space-between;
      align-items: flex-end;
      flex-wrap: wrap;
      gap: 1rem;
      margin-bottom: 1.5rem;
    }

    .section-header h2 { font-size: 1.8rem; letter-spacing: 0.03em; }
    .result-count { font-size: 0.9rem; color: var(--muted); margin-top: 0.2rem; }

    .filters { display: flex; flex-wrap: wrap; gap: 0.65rem; }
    .filters input, .filters select {
      padding: 0.62rem 0.9rem;
      border: 1px solid var(--border);
      border-radius: var(--radius);
      background: var(--surface);
      min-width: 150px;
    }

    /* Larger, cleaner cards */
    .product-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(290px, 1fr));
      gap: 1.5rem;
    }

    .product-card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 14px;
      overflow: hidden;
      display: flex;
      flex-direction: column;
      transition: transform 0.2s ease, box-shadow 0.2s ease;
    }

    .product-card:hover {
      transform: translateY(-4px);
      box-shadow: var(--shadow);
    }

    .product-img-wrap {
      aspect-ratio: 4 / 3;
      background: #f5f5f4;
      overflow: hidden;
      position: relative;
    }

    .product-img-wrap img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      display: block;
    }

    .brand-tag {
      position: absolute;
      top: 0.7rem;
      left: 0.7rem;
      background: rgba(28, 25, 23, 0.85);
      color: #fff;
      font-size: 0.72rem;
      font-weight: 600;
      letter-spacing: 0.06em;
      padding: 0.25rem 0.6rem;
      border-radius: 999px;
      text-transform: uppercase;
    }

    .product-body { padding: 1.1rem; display: flex; flex-direction: column; gap: 0.45rem; flex: 1; }
    .product-meta { font-size: 0.76rem; color: var(--muted); text-transform: uppercase; letter-spacing: 0.06em; }
    .product-title { font-size: 1.12rem; font-weight: 600; }
    .product-desc { font-size: 0.88rem; color: var(--muted); margin-bottom: 0.4rem; }
    .product-footer { margin-top: auto; display: flex; align-items: center; justify-content: space-between; gap: 0.5rem; padding-top: 0.65rem; border-top: 1px solid #f5f5f4; }
    .product-price { font-weight: 700; font-size: 1.1rem; }
    .add-btn { background: var(--accent); color: #fff; border: none; padding: 0.55rem 1rem; border-radius: 8px; cursor: pointer; font-size: 0.86rem; font-weight: 600; }
    .add-btn:hover { background: var(--accent-hover); }

    .pagination {
      display: flex;
      justify-content: center;
      align-items: center;
      gap: 0.75rem;
      margin-top: 2.25rem;
      flex-wrap: wrap;
    }

    .page-btn {
      border: 1px solid var(--border);
      background: var(--surface);
      padding: 0.55rem 1rem;
      border-radius: var(--radius);
      cursor: pointer;
      font-weight: 600;
    }

    .page-btn:disabled { opacity: 0.45; cursor: not-allowed; }

    .newsletter {
      max-width: 1360px;
      margin: 3.5rem auto;
      padding: 3rem 1.5rem;
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 16px;
      text-align: center;
    }
    .newsletter h2 { font-size: 1.6rem; margin-bottom: 0.5rem; }
    .newsletter p { color: var(--muted); margin-bottom: 1.5rem; }
    .newsletter-form { display: flex; max-width: 440px; margin: 0 auto; gap: 0.5rem; }
    .newsletter-form input { flex: 1; padding: 0.7rem 0.95rem; border: 1px solid var(--border); border-radius: var(--radius); }
    .newsletter-form button { padding: 0.7rem 1.3rem; background: var(--accent); color: #fff; border: none; border-radius: var(--radius); font-weight: 600; cursor: pointer; }

    footer { border-top: 1px solid var(--border); background: var(--surface); padding: 2rem 1.5rem; text-align: center; color: var(--muted); font-size: 0.9rem; }

    .drawer-overlay {
      position: fixed;
      inset: 0;
      background: rgba(0, 0, 0, 0.45);
      opacity: 0;
      visibility: hidden;
      transition: opacity 0.25s ease, visibility 0.25s ease;
      z-index: 200;
    }
    .drawer-overlay.open { opacity: 1; visibility: visible; }

    .cart-drawer, .seller-panel {
      position: fixed;
      top: 0;
      right: 0;
      height: 100%;
      width: min(430px, 100vw);
      background: var(--surface);
      box-shadow: -8px 0 30px rgba(0, 0, 0, 0.12);
      transform: translateX(100%);
      transition: transform 0.3s ease;
      z-index: 250;
      display: flex;
      flex-direction: column;
    }
    .cart-drawer.open, .seller-panel.open { transform: translateX(0); }

    .drawer-header { padding: 1.25rem 1.5rem; border-bottom: 1px solid var(--border); display: flex; justify-content: space-between; align-items: center; }
    .drawer-body { padding: 1.25rem 1.5rem; overflow-y: auto; flex: 1; }
    .drawer-footer { padding: 1.25rem 1.5rem; border-top: 1px solid var(--border); background: var(--bg); }
    .close-btn { background: transparent; border: none; font-size: 1.5rem; cursor: pointer; color: var(--muted); }
    .cart-total-row { display: flex; justify-content: space-between; font-weight: 700; font-size: 1.1rem; margin-bottom: 1rem; }
    .empty-cart { text-align: center; color: var(--muted); padding: 2.5rem 1rem; }
    .cart-item { border-bottom: 1px solid var(--border); padding: 0.85rem 0; }
    .cart-item-info strong { display: block; margin-bottom: 0.25rem; }
    .cart-item-info p { font-size: 0.88rem; color: var(--muted); margin-bottom: 0.5rem; }
    .cart-item-actions { display: flex; align-items: center; gap: 0.5rem; }
    .cart-item-actions button { background: #f5f5f4; border: 1px solid var(--border); padding: 0.2rem 0.6rem; border-radius: 4px; cursor: pointer; font-size: 0.85rem; }
    .cart-item-actions button:last-child { margin-left: auto; color: var(--danger); background: transparent; border-color: #fecaca; }

    .seller-stats { display: grid; grid-template-columns: repeat(3, 1fr); gap: 0.5rem; margin-bottom: 1.25rem; }
    .stat-box { background: var(--bg); border: 1px solid var(--border); border-radius: var(--radius); padding: 0.65rem; text-align: center; }
    .stat-box span { display: block; font-size: 0.72rem; color: var(--muted); text-transform: uppercase; }
    .stat-box strong { font-size: 1rem; }

    .seller-form { display: flex; flex-direction: column; gap: 0.7rem; margin-bottom: 1.5rem; }
    .seller-form input, .seller-form select, .seller-form textarea { width: 100%; padding: 0.55rem 0.75rem; border: 1px solid var(--border); border-radius: 6px; }
    .seller-product-list { display: flex; flex-direction: column; gap: 0.6rem; }
    .seller-product-row { display: flex; align-items: center; justify-content: space-between; gap: 0.5rem; padding: 0.6rem; border: 1px solid var(--border); border-radius: 6px; font-size: 0.88rem; }
    .seller-product-row span { flex: 1; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .seller-product-row button { background: transparent; border: 1px solid #fecaca; color: var(--danger); padding: 0.25rem 0.55rem; border-radius: 4px; cursor: pointer; font-size: 0.8rem; }

    .toast {
      position: fixed;
      bottom: 1.5rem;
      left: 50%;
      transform: translateX(-50%) translateY(100px);
      background: var(--accent);
      color: #fff;
      padding: 0.75rem 1.35rem;
      border-radius: 999px;
      font-size: 0.9rem;
      box-shadow: var(--shadow);
      opacity: 0;
      transition: transform 0.25s ease, opacity 0.25s ease;
      z-index: 400;
      pointer-events: none;
      text-align: center;
    }
    .toast.show { transform: translateX(-50%) translateY(0); opacity: 1; }

    @media (max-width: 768px) {
      .nav-links { display: none; }
      .mobile-menu-btn { display: inline-flex; }
      .newsletter-form { flex-direction: column; }
      .product-grid { grid-template-columns: 1fr; }
    }
  </style>
</head>
<body>
  <div class="announcement-bar">
    <span>100 Curated Articles • Branded Jackets &amp; Shoes • Code:</span>
    <button class="coupon-btn" id="copyCoupon" type="button">VELORA10</button>
  </div>

  <header>
    <div class="nav-container">
      <a href="#" class="brand">VELOURA</a>
      <nav class="nav-links">
        <a href="#collection">Collection</a>
        <a href="#newsletter">Newsletter</a>
      </nav>
      <div class="nav-actions">
        <button class="icon-btn" id="sellerToggle" type="button">Seller Panel</button>
        <button class="icon-btn" id="openCart" type="button">
          Bag <span class="bag-badge" id="bagCount">0</span>
        </button>
        <button class="icon-btn mobile-menu-btn" id="mobileMenuBtn" type="button" aria-label="Menu">☰</button>
      </div>
    </div>
    <nav class="mobile-nav" id="mobileNav">
      <a href="#collection">Collection</a>
      <a href="#newsletter">Newsletter</a>
    </nav>
  </header>

  <section class="hero">
    <h1>BRANDED JACKETS &amp; SHOES</h1>
    <p>100 articles with guaranteed inline artwork so no product image ever disappears on GitHub Pages.</p>
    <a href="#collection" class="btn-primary">Explore 100 Articles</a>
  </section>

  <section class="shop-section" id="collection">
    <div class="section-header">
      <div>
        <h2>Catalog</h2>
        <p class="result-count" id="resultCount">Showing 0 products</p>
      </div>
      <div class="filters">
        <input type="search" id="searchInput" placeholder="Search jacket, shoe, brand..." />
        <select id="categoryFilter">
          <option value="all">All Categories</option>
          <option value="Men">Men</option>
          <option value="Women">Women</option>
          <option value="Unisex">Unisex</option>
        </select>
        <select id="typeFilter">
          <option value="all">All Types</option>
          <option value="Jackets">Branded Jackets</option>
          <option value="Shoes">Shoes</option>
          <option value="Apparel">Apparel</option>
          <option value="Bags">Bags</option>
        </select>
      </div>
    </div>

    <div class="product-grid" id="productGrid"></div>

    <div class="pagination">
      <button class="page-btn" id="prevPage" type="button">Previous</button>
      <span id="pageInfo">Page 1</span>
      <button class="page-btn" id="nextPage" type="button">Next</button>
    </div>
  </section>

  <section class="newsletter" id="newsletter">
    <h2>Join the VELOURA Circle</h2>
    <p>Get early access to seasonal jacket drops and footwear restocks.</p>
    <form class="newsletter-form" id="newsletterForm">
      <input type="email" id="newsletterEmail" placeholder="Enter your email address" required />
      <button type="submit">Subscribe</button>
    </form>
  </section>

  <footer>
    <p>&copy; <span id="year"></span> VELOURA. All rights reserved.</p>
  </footer>

  <div class="drawer-overlay" id="drawerOverlay"></div>

  <aside class="cart-drawer" id="cartDrawer" aria-label="Shopping Bag">
    <div class="drawer-header">
      <h3>Shopping Bag</h3>
      <button class="close-btn" id="closeCart" type="button" aria-label="Close Cart">&times;</button>
    </div>
    <div class="drawer-body" id="cartItems"></div>
    <div class="drawer-footer">
      <div class="cart-total-row">
        <span>Total</span>
        <span id="cartTotal">$0.00</span>
      </div>
      <button class="btn-dark" id="checkoutBtn" type="button">Proceed to Checkout</button>
    </div>
  </aside>

  <aside class="seller-panel" id="sellerPanel" aria-label="Seller Dashboard">
    <div class="drawer-header">
      <h3>Seller Dashboard</h3>
      <button class="close-btn" id="closeSeller" type="button" aria-label="Close Seller Panel">&times;</button>
    </div>
    <div class="drawer-body">
      <div class="seller-stats">
        <div class="stat-box"><span>Products</span><strong id="statProducts">0</strong></div>
        <div class="stat-box"><span>In Bag</span><strong id="statCart">0</strong></div>
        <div class="stat-box"><span>Bag Value</span><strong id="statRevenue">$0.00</strong></div>
      </div>

      <button class="btn-dark" id="resetCatalogBtn" type="button" style="margin-bottom: 1.25rem; background:#57534e;">
        Reset Catalog to 100 Articles
      </button>

      <h4 style="margin-bottom: 0.65rem;">Add New Product</h4>
      <form class="seller-form" id="productForm">
        <input type="text" id="productBrand" placeholder="Brand (e.g., VELOURA Atelier)" required />
        <input type="text" id="productName" placeholder="Product Name" required />
        <input type="number" id="productPrice" placeholder="Price (USD)" step="0.01" min="0.01" required />
        <select id="productCategory">
          <option value="Men">Men</option>
          <option value="Women">Women</option>
          <option value="Unisex">Unisex</option>
        </select>
        <select id="productType">
          <option value="Jackets">Jackets</option>
          <option value="Shoes">Shoes</option>
          <option value="Apparel">Apparel</option>
          <option value="Bags">Bags</option>
        </select>
        <input type="url" id="productImage" placeholder="Optional HTTPS Image URL (auto-fallback if blocked)" />
        <textarea id="productDescription" rows="2" placeholder="Short description"></textarea>
        <button class="btn-dark" type="submit">Add Product</button>
      </form>

      <h4 style="margin-bottom: 0.65rem;">Manage Products (Top 30 shown)</h4>
      <div class="seller-product-list" id="sellerProductList"></div>
    </div>
  </aside>

  <div class="toast" id="toast" role="status" aria-live="polite"></div>

  <script>
    const STORAGE_KEYS = {
      products: "veloura_catalog_100_v1",
      cart: "veloura_cart_100_v1",
      subscribers: "veloura_subs_100_v1"
    };

    const PAGE_SIZE = 24;
    let currentPage = 1;

    // Guaranteed inline SVG artwork so images NEVER disappear on GitHub Pages
    function makeProductArtwork(brand, label, type, bgHex, fgHex) {
      const safeBrand = String(brand).slice(0, 18).replace(/[<>&"]/g, "");
      const safeLabel = String(label).slice(0, 24).replace(/[<>&"]/g, "");

      let icon = "";
      if (type === "Jackets") {
        icon = `
          <path d="M95 55 L135 45 L160 72 L200 45 L240 55 L268 115 L234 128 L220 98 L220 218 L140 218 L140 98 L126 128 L92 115 Z"
                fill="${fgHex}" opacity="0.92"/>
          <line x1="180" y1="68" x2="180" y2="218" stroke="${bgHex}" stroke-width="4"/>
        `;
      } else if (type === "Shoes") {
        icon = `
          <path d="M74 176 L112 126 L146 138 L178 156 L278 166 C294 168 302 180 300 194 L72 194 Z"
                fill="${fgHex}" opacity="0.92"/>
          <rect x="70" y="194" width="232" height="16" rx="8" fill="${fgHex}" opacity="0.55"/>
        `;
      } else if (type === "Bags") {
        icon = `
          <path d="M138 102 C138 66 222 66 222 102" fill="none" stroke="${fgHex}" stroke-width="10"/>
          <rect x="104" y="102" width="152" height="114" rx="14" fill="${fgHex}" opacity="0.92"/>
        `;
      } else {
        icon = `
          <path d="M108 66 L145 55 L180 80 L215 55 L252 66 L272 116 L242 128 L228 102 L228 216 L132 216 L132 102 L118 128 L88 116 Z"
                fill="${fgHex}" opacity="0.9"/>
        `;
      }

      const svg = `
        <svg xmlns="http://www.w3.org/2000/svg" width="600" height="450" viewBox="0 0 360 270">
          <defs>
            <linearGradient id="g" x1="0" y1="0" x2="1" y2="1">
              <stop offset="0%" stop-color="${bgHex}"/>
              <stop offset="100%" stop-color="#1c1917" stop-opacity="0.18"/>
            </linearGradient>
          </defs>
          <rect width="360" height="270" fill="url(#g)"/>
          ${icon}
          <text x="180" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="700" fill="${fgHex}">
            ${safeBrand} — ${safeLabel}
          </text>
        </svg>
      `.trim();

      return "data:image/svg+xml;utf8," + encodeURIComponent(svg);
    }

    // Generate exactly 100 items: 30 Branded Jackets, 40 Shoes, 20 Apparel, 10 Bags
    function build100Products() {
      const jacketBrands = [
        "VELOURA Atelier", "Nordic Crest", "Aurelia Moto", "Vanguard Sartorial",
        "Kuro Technical", "Soren Heritage"
      ];
      const jacketStyles = [
        "Leather Moto Jacket", "Bomber Jacket", "Quilted Puffer Jacket",
        "Suede Trucker Jacket", "Trench Jacket"
      ];
      const shoeBrands = [
        "VELOURA Footwear", "Corso Milano", "Apex Stride", "Brampton Craft",
        "Solis Atelier", "Kinetix Lab", "Alder & Co.", "Veloce"
      ];
      const shoeStyles = [
        "Court Sneakers", "Chelsea Boots", "Penny Loafers",
        "Marathon Runners", "Derby Shoes"
      ];
      const palettes = [
        ["#e7e5e4", "#1c1917"],
        ["#292524", "#faf9f6"],
        ["#d6d3d1", "#292524"],
        ["#44403c", "#f5f5f4"],
        ["#a8a29e", "#1c1917"]
      ];

      const list = [];
      let id = 1;

      // 30 Branded Jackets
      for (let i = 0; i < 30; i++) {
        const brand = jacketBrands[i % jacketBrands.length];
        const style = jacketStyles[i % jacketStyles.length];
        const category = i % 3 === 0 ? "Women" : i % 3 === 1 ? "Men" : "Unisex";
        const [bg, fg] = palettes[i % palettes.length];
        const name = `${brand} ${style} #${i + 1}`;
        list.push({
          id: id++,
          brand,
          name,
          price: 185 + (i % 8) * 35,
          category,
          type: "Jackets",
          image: makeProductArtwork(brand, style, "Jackets", bg, fg),
          description: `Branded ${style.toLowerCase()} with reinforced stitching and seasonal lining.`
        });
      }

      // 40 Shoes
      for (let i = 0; i < 40; i++) {
        const brand = shoeBrands[i % shoeBrands.length];
        const style = shoeStyles[i % shoeStyles.length];
        const category = i % 2 === 0 ? "Men" : i % 3 === 0 ? "Unisex" : "Women";
        const [bg, fg] = palettes[(i + 1) % palettes.length];
        const name = `${brand} ${style} #${i + 1}`;
        list.push({
          id: id++,
          brand,
          name,
          price: 110 + (i % 7) * 24,
          category,
          type: "Shoes",
          image: makeProductArtwork(brand, style, "Shoes", bg, fg),
          description: `Cushioned ${style.toLowerCase()} built for all-day comfort and grip.`
        });
      }

      // 20 Apparel
      const apparelNames = ["Cashmere Crewneck", "Tailored Wool Trousers", "Linen Overshirt", "Merino Cardigan"];
      for (let i = 0; i < 20; i++) {
        const brand = "VELOURA Essentials";
        const style = apparelNames[i % apparelNames.length];
        const category = i % 2 === 0 ? "Women" : "Men";
        const [bg, fg] = palettes[(i + 2) % palettes.length];
        list.push({
          id: id++,
          brand,
          name: `${brand} ${style} #${i + 1}`,
          price: 85 + (i % 5) * 22,
          category,
          type: "Apparel",
          image: makeProductArtwork(brand, style, "Apparel", bg, fg),
          description: `Breathable ${style.toLowerCase()} tailored for clean everyday layering.`
        });
      }

      // 10 Bags
      const bagNames = ["Structured Tote", "Weekender Duffel", "Crossbody Messenger", "Leather Backpack"];
      for (let i = 0; i < 10; i++) {
        const brand = "VELOURA Leather";
        const style = bagNames[i % bagNames.length];
        const [bg, fg] = palettes[(i + 3) % palettes.length];
        list.push({
          id: id++,
          brand,
          name: `${brand} ${style} #${i + 1}`,
          price: 145 + (i % 4) * 38,
          category: "Unisex",
          type: "Bags",
          image: makeProductArtwork(brand, style, "Bags", bg, fg),
          description: `Structured ${style.toLowerCase()} with brass hardware and laptop sleeve.`
        });
      }

      return list;
    }

    function loadJSON(key, fallback) {
      try {
        const raw = localStorage.getItem(key);
        return raw ? JSON.parse(raw) : fallback;
      } catch {
        return fallback;
      }
    }

    function saveJSON(key, value) {
      try { localStorage.setItem(key, JSON.stringify(value)); } catch {}
    }

    let products = loadJSON(STORAGE_KEYS.products, null);
    if (!Array.isArray(products) || products.length < 50) {
      products = build100Products();
      saveJSON(STORAGE_KEYS.products, products);
    }

    let cart = loadJSON(STORAGE_KEYS.cart, []);
    let subscribers = loadJSON(STORAGE_KEYS.subscribers, []);

    function money(value) {
      return new Intl.NumberFormat("en-US", { style: "currency", currency: "USD" }).format(value);
    }

    function escapeHTML(str) {
      return String(str)
        .replace(/&/g, "&amp;")
        .replace(/</g, "&lt;")
        .replace(/>/g, "&gt;")
        .replace(/"/g, "&quot;")
        .replace(/'/g, "&#39;");
    }

    function getFilteredProducts() {
      const query = document.getElementById("searchInput").value.trim().toLowerCase();
      const category = document.getElementById("categoryFilter").value;
      const type = document.getElementById("typeFilter").value;

      return products.filter(p => {
        const matchesQuery =
          p.name.toLowerCase().includes(query) ||
          (p.brand || "").toLowerCase().includes(query) ||
          (p.description || "").toLowerCase().includes(query);
        const matchesCategory = category === "all" || p.category === category;
        const matchesType = type === "all" || p.type === type;
        return matchesQuery && matchesCategory && matchesType;
      });
    }

    function renderProducts() {
      const grid = document.getElementById("productGrid");
      const filtered = getFilteredProducts();
      const totalPages = Math.max(1, Math.ceil(filtered.length / PAGE_SIZE));
      if (currentPage > totalPages) currentPage = totalPages;

      const start = (currentPage - 1) * PAGE_SIZE;
      const pageItems = filtered.slice(start, start + PAGE_SIZE);

      document.getElementById("resultCount").textContent =
        `Showing ${pageItems.length} of ${filtered.length} matching articles (Total catalog: ${products.length})`;

      if (!pageItems.length) {
        grid.innerHTML = `<p style="grid-column: 1 / -1; text-align: center; color: var(--muted); padding: 2.5rem;">No products match your filters.</p>`;
      } else {
        grid.innerHTML = pageItems.map(product => {
          const fallback = makeProductArtwork(product.brand || "VELOURA", product.name, product.type, "#e7e5e4", "#1c1917");
          return `
            <article class="product-card">
              <div class="product-img-wrap">
                <span class="brand-tag">${escapeHTML(product.brand || "VELOURA")}</span>
                <img
                  src="${escapeHTML(product.image)}"
                  alt="${escapeHTML(product.name)}"
                  loading="lazy"
                  onerror="this.onerror=null;this.src='${fallback}';"
                />
              </div>
              <div class="product-body">
                <span class="product-meta">${escapeHTML(product.category)} &bull; ${escapeHTML(product.type)}</span>
                <h3 class="product-title">${escapeHTML(product.name)}</h3>
                <p class="product-desc">${escapeHTML(product.description || "")}</p>
                <div class="product-footer">
                  <span class="product-price">${money(product.price)}</span>
                  <button class="add-btn" onclick="addToCart(${product.id})">Add to Bag</button>
                </div>
              </div>
            </article>
          `;
        }).join("");
      }

      document.getElementById("pageInfo").textContent = `Page ${currentPage} of ${totalPages}`;
      document.getElementById("prevPage").disabled = currentPage <= 1;
      document.getElementById("nextPage").disabled = currentPage >= totalPages;

      renderSellerProducts();
      updateStats();
    }

    document.getElementById("searchInput").addEventListener("input", () => { currentPage = 1; renderProducts(); });
    document.getElementById("categoryFilter").addEventListener("change", () => { currentPage = 1; renderProducts(); });
    document.getElementById("typeFilter").addEventListener("change", () => { currentPage = 1; renderProducts(); });
    document.getElementById("prevPage").addEventListener("click", () => { currentPage = Math.max(1, currentPage - 1); renderProducts(); });
    document.getElementById("nextPage").addEventListener("click", () => { currentPage += 1; renderProducts(); });

    function addToCart(id) {
      const product = products.find(p => p.id === id);
      if (!product) return;

      const existing = cart.find(item => item.id === id);
      if (existing) existing.quantity += 1;
      else cart.push({ ...product, quantity: 1 });

      saveJSON(STORAGE_KEYS.cart, cart);
      renderCart();
      showToast(`${product.name} added to bag`);
    }

    function updateQuantity(id, delta) {
      const item = cart.find(entry => entry.id === id);
      if (!item) return;

      item.quantity += delta;
      if (item.quantity <= 0) cart = cart.filter(entry => entry.id !== id);

      saveJSON(STORAGE_KEYS.cart, cart);
      renderCart();
    }

    function removeFromCart(id) {
      cart = cart.filter(item => item.id !== id);
      saveJSON(STORAGE_KEYS.cart, cart);
      renderCart();
      showToast("Item removed from bag");
    }

    function renderCart() {
      const cartItems = document.getElementById("cartItems");
      if (!cart.length) {
        cartItems.innerHTML = `<div class="empty-cart">Your shopping bag is currently empty.</div>`;
      } else {
        cartItems.innerHTML = cart.map(item => `
          <div class="cart-item">
            <div class="cart-item-info">
              <strong>${escapeHTML(item.name)}</strong>
              <p>${money(item.price)} × ${item.quantity}</p>
              <div class="cart-item-actions">
                <button onclick="updateQuantity(${item.id}, -1)">−</button>
                <span>${item.quantity}</span>
                <button onclick="updateQuantity(${item.id}, 1)">+</button>
                <button onclick="removeFromCart(${item.id})">Remove</button>
              </div>
            </div>
          </div>
        `).join("");
      }

      document.getElementById("cartTotal").textContent =
        money(cart.reduce((sum, item) => sum + item.price * item.quantity, 0));
      document.getElementById("bagCount").textContent =
        cart.reduce((sum, item) => sum + item.quantity, 0);

      updateStats();
    }

    function openCartDrawer() {
      document.getElementById("cartDrawer").classList.add("open");
      document.getElementById("drawerOverlay").classList.add("open");
      document.body.classList.add("no-scroll");
    }

    function closeCartDrawer() {
      document.getElementById("cartDrawer").classList.remove("open");
      document.getElementById("drawerOverlay").classList.remove("open");
      document.body.classList.remove("no-scroll");
    }

    document.getElementById("openCart").addEventListener("click", openCartDrawer);
    document.getElementById("closeCart").addEventListener("click", closeCartDrawer);
    document.getElementById("drawerOverlay").addEventListener("click", closeCartDrawer);

    document.addEventListener("keydown", event => {
      if (event.key === "Escape") {
        closeCartDrawer();
        closeSellerPanel();
      }
    });

    function openSellerPanel() { document.getElementById("sellerPanel").classList.add("open"); }
    function closeSellerPanel() { document.getElementById("sellerPanel").classList.remove("open"); }
    document.getElementById("sellerToggle").addEventListener("click", openSellerPanel);
    document.getElementById("closeSeller").addEventListener("click", closeSellerPanel);

    function renderSellerProducts() {
      const list = document.getElementById("sellerProductList");
      const slice = products.slice(0, 30);
      if (!slice.length) {
        list.innerHTML = "<p>No products added yet.</p>";
        return;
      }
      list.innerHTML = slice.map(product => `
        <div class="seller-product-row">
          <span>${escapeHTML(product.name)}</span>
          <strong>${money(product.price)}</strong>
          <button onclick="deleteProduct(${product.id})">Delete</button>
        </div>
      `).join("");
    }

    function deleteProduct(id) {
      products = products.filter(product => product.id !== id);
      cart = cart.filter(item => item.id !== id);
      saveJSON(STORAGE_KEYS.products, products);
      saveJSON(STORAGE_KEYS.cart, cart);
      renderProducts();
      renderCart();
      showToast("Product removed");
    }

    document.getElementById("resetCatalogBtn").addEventListener("click", () => {
      products = build100Products();
      saveJSON(STORAGE_KEYS.products, products);
      currentPage = 1;
      renderProducts();
      showToast("Catalog reset to 100 articles!");
    });

    document.getElementById("productForm").addEventListener("submit", event => {
      event.preventDefault();
      const brand = document.getElementById("productBrand").value.trim() || "VELOURA";
      const name = document.getElementById("productName").value.trim();
      const price = Number(document.getElementById("productPrice").value);
      const category = document.getElementById("productCategory").value;
      const type = document.getElementById("productType").value;
      const imageInput = document.getElementById("productImage").value.trim();
      const description = document.getElementById("productDescription").value.trim();

      if (!name || !Number.isFinite(price) || price <= 0) {
        showToast("Please enter valid product details");
        return;
      }

      let image = makeProductArtwork(brand, name, type, "#292524", "#faf9f6");
      if (imageInput) {
        try {
          const parsed = new URL(imageInput);
          if (parsed.protocol === "https:") image = parsed.href;
        } catch {
          showToast("Invalid URL — using generated product artwork.");
        }
      }

      products.unshift({ id: Date.now(), brand, name, price, category, type, image, description });
      saveJSON(STORAGE_KEYS.products, products);
      currentPage = 1;
      renderProducts();
      event.target.reset();
      showToast("New product added!");
    });

    function updateStats() {
      const productStat = document.getElementById("statProducts");
      const cartStat = document.getElementById("statCart");
      const revenueStat = document.getElementById("statRevenue");

      if (productStat) productStat.textContent = products.length;
      if (cartStat) cartStat.textContent = cart.reduce((sum, item) => sum + item.quantity, 0);
      if (revenueStat) {
        revenueStat.textContent = money(cart.reduce((sum, item) => sum + item.price * item.quantity, 0));
      }
    }

    document.getElementById("newsletterForm").addEventListener("submit", event => {
      event.preventDefault();
      const email = document.getElementById("newsletterEmail").value.trim().toLowerCase();
      if (!email) return;
      if (!subscribers.includes(email)) {
        subscribers.push(email);
        saveJSON(STORAGE_KEYS.subscribers, subscribers);
      }
      showToast("Thank you for joining VELOURA!");
      event.target.reset();
    });

    document.getElementById("copyCoupon").addEventListener("click", async () => {
      try {
        await navigator.clipboard.writeText("VELORA10");
        showToast("Coupon code copied!");
      } catch {
        showToast("Coupon code: VELORA10");
      }
    });

    document.getElementById("mobileMenuBtn").addEventListener("click", () => {
      document.getElementById("mobileNav").classList.toggle("open");
    });

    document.querySelectorAll("#mobileNav a").forEach(link => {
      link.addEventListener("click", () => document.getElementById("mobileNav").classList.remove("open"));
    });

    document.getElementById("checkoutBtn").addEventListener("click", () => {
      if (!cart.length) {
        showToast("Your shopping bag is empty");
        return;
      }
      const total = cart.reduce((sum, item) => sum + item.price * item.quantity, 0);
      cart = [];
      saveJSON(STORAGE_KEYS.cart, cart);
      renderCart();
      closeCartDrawer();
      showToast(`Demo order placed (${money(total)}).`);
    });

    let toastTimer;
    function showToast(message) {
      const toast = document.getElementById("toast");
      toast.textContent = message;
      toast.classList.add("show");
      clearTimeout(toastTimer);
      toastTimer = setTimeout(() => toast.classList.remove("show"), 2800);
    }

    document.getElementById("year").textContent = new Date().getFullYear();
    renderProducts();
    renderCart();
    updateStats();
  </script>
</body>
</html>
