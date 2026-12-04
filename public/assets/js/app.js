/**
 * FRUITBOXX Client Store & Catalog Data
 * Mirrors database/schema.sql seed data; swap getBoxes() to fetch('/api/boxes') when backend is live.
 */
window.FruitBoxx = (() => {
  const CART_STORAGE_KEY = 'fruitboxx_cart_v1';

  const BOXES = [
    {
      id: 1,
      slug: 'tropical-sunset-box',
      category: 'exotic',
      categoryLabel: 'Exotic',
      badgeBg: 'bg-light-tertiary',
      badgeText: 'text-light-on-tertiary',
      name: 'Tropical Sunset Box',
      weightLabel: '1.2 kg',
      summary: 'Mango, dragonfruit, passionfruit',
      description: '1.2 kg net weight · 13 hand-selected exotic fruits picked at dawn and dispatched chilled.',
      price: 549,
      etaMins: 12,
      rating: 4.9,
      reviews: 342,
      hub: 'Cold-Hub #4 (Indiranagar)',
      featured: true,
      image: 'https://lh3.googleusercontent.com/aida/ALJJyrCgZY7AGrzpTOLrYawKkb9XwJF6VDRRZ13QgYKY5DUBwwhlFqxV70hUcxw30K16ygnYDc2R5Ig8dNHR8Esa9apWNspadChwwD0L4hGKUEyi33NbtRTAQ86gxT0XvrH2qwzFcgJUExOXUji96nyMAtEWSRn08-BYrlVzPXAyp-qWMNmFmCiz6KUr9WI4hP-vVjYqKUg8meVvg-wCpygTTNsmaY5CH5ikmTOS7vcjphjAeBqijSLUifwU5XTuUWU',
      items: [
        { name: 'Ratnagiri Alphonso Mangoes', note: 'Tree-ripened · Maharashtra', qty: '2 pcs', grams: '420 g', icon: 'nutrition', tint: 'bg-light-secondary-container/20 text-light-secondary' },
        { name: 'Pink Pitaya Dragonfruit', note: 'Vibrant magenta flesh · Gujarat', qty: '1 pc', grams: '350 g', icon: 'spa', tint: 'bg-light-tertiary-container/20 text-light-tertiary' },
        { name: 'Purple Passionfruit', note: 'Aromatic & tart-sweet · Coorg', qty: '4 pcs', grams: '230 g', icon: 'sunny', tint: 'bg-light-primary-container/20 text-light-primary' },
        { name: 'Sweet Rambutan', note: 'Juicy & chilled · Kerala', qty: '6 pcs', grams: '200 g', icon: 'eco', tint: 'bg-light-secondary-container/20 text-light-secondary' },
      ],
    },
    {
      id: 2,
      slug: 'citrus-immunity-box',
      category: 'vitamin-c',
      categoryLabel: 'Vitamin C Loaded',
      badgeBg: 'bg-light-secondary',
      badgeText: 'text-light-on-secondary',
      name: 'Citrus Immunity Box',
      weightLabel: '1.4 kg',
      summary: 'Nagpur orange, kiwi, mosambi, grapefruit',
      description: '1.4 kg net weight · Only citrus fruits loaded with natural Vitamin C for daily immunity.',
      price: 399,
      etaMins: 10,
      rating: 4.85,
      reviews: 218,
      hub: 'Cold-Hub #7 (Koramangala)',
      featured: false,
      image: 'https://lh3.googleusercontent.com/aida/ALJJyrDX3_rpntRrAAs76VdmqlKLqe104m0YoOLTB8ew_4P9B4dKWjhA896oEGr_KlxARfrcJbgHW5O0SCIH1gZpKbarqfc_969Whgxlr_Q3VgRfKzkmBWIYT0kNLGByRpAadNPXAD4l3uuDGIqhklH860V2ZkPVwT6l_T1qlfdLPSCM6uBtKiOc0Td9mqehWsHv9nqrH4ErcQoDGDS8WlqrMlJpyTsabxkFbhfnqIutwyLoW0H9PDcG6Ixrqrh26so',
      items: [
        { name: 'Nagpur Santra & Blood Orange', note: 'Rich Vitamin C · Maharashtra', qty: '3 pcs', grams: '540 g', icon: 'wb_sunny', tint: 'bg-light-secondary-container/20 text-light-secondary' },
        { name: 'Golden Kiwi', note: 'Tangy Vitamin C powerhouse', qty: '3 pcs', grams: '285 g', icon: 'nutrition', tint: 'bg-light-primary-container/20 text-light-primary' },
        { name: 'Ruby Red Grapefruit', note: 'Crisp & zesty citrus', qty: '1 pc', grams: '280 g', icon: 'wb_sunny', tint: 'bg-light-tertiary-container/20 text-light-tertiary' },
        { name: 'Sweet Mosambi & Kinnow', note: 'Fragrant & juicy', qty: '3 pcs', grams: '255 g', icon: 'eco', tint: 'bg-light-secondary-container/20 text-light-secondary' },
      ],
    },
    {
      id: 3,
      slug: 'autumn-orchard-crisp',
      category: 'seasonal',
      categoryLabel: 'Seasonal',
      badgeBg: 'bg-light-primary',
      badgeText: 'text-light-on-primary',
      name: 'Himalayan Orchard Crisp',
      weightLabel: '1.5 kg',
      summary: 'Himachal apple, Nashik pear, figs',
      description: '1.5 kg net weight · A hand-picked seasonal portion—just enough fresh orchard fruit without excess.',
      price: 449,
      etaMins: 12,
      rating: 4.8,
      reviews: 164,
      hub: 'Cold-Hub #4 (Indiranagar)',
      featured: false,
      image: 'https://lh3.googleusercontent.com/aida/ALJJyrD2cgDXg2VnsEcQZzX--X6Cny0NYIiwGGqwRNqwLwIO0DuQr7lOCIg4Qk_E0NTLe9hF5qZaVSXew7vwp86RsujFMNukcGbO1c8J6e8F3aHw06vk3j5DNf2VnMU_SNk-ypXzLYvUCBZwFOsWIxW_VQAgbZ-thUvoHbXg4ygA-kULtjWGryWOqq5sLYPC56GwK1itk1QKDKWIQvpdx4s4_ZBeJqKd059tTp1t4C5Wal0AhmOoaY947gBi9PE-sg',
      items: [
        { name: 'Himachal Honeycrisp Apple', note: 'Hand-picked orchard crisp', qty: '2 pcs', grams: '440 g', icon: 'eco', tint: 'bg-light-primary-container/20 text-light-primary' },
        { name: 'Kashmiri Babugosha Pear', note: 'Juicy & floral crunch', qty: '2 pcs', grams: '480 g', icon: 'nutrition', tint: 'bg-light-secondary-container/20 text-light-secondary' },
        { name: 'Poona Anjeer (Figs)', note: 'Velvety seasonal harvest', qty: '5 pcs', grams: '275 g', icon: 'spa', tint: 'bg-light-tertiary-container/20 text-light-tertiary' },
      ],
    },
    {
      id: 4,
      slug: 'berry-melon-medley',
      category: 'mixtures',
      categoryLabel: 'Fruit Mixtures',
      badgeBg: 'bg-light-surface-container-high',
      badgeText: 'text-light-on-surface',
      name: 'Berry & Melon Medley',
      weightLabel: '800 g',
      summary: 'Mahabaleshwar strawberries, blueberries, melon',
      description: '800 g net weight · Light, ready-to-eat fruit mixture curated for snacking and breakfast bowls.',
      price: 349,
      etaMins: 12,
      rating: 4.75,
      reviews: 129,
      hub: 'Cold-Hub #4 (Indiranagar)',
      featured: false,
      image: 'https://lh3.googleusercontent.com/aida/ALJJyrBx2L-N9SbRT-z1j_w98eaFK89xI2xVAlhi-4kEa_FCEkpNHbzUtsyF4MwhCjfkg2bLUXn6rJPT26kiMuiJAXQbpILkik1tDA5ic0cZqgDUR77tnOji8FoChDm4IgCPhLZA5UAoys7DhSa8Ln9UEskkIY-OxAkHpCvrvmA8bf2Ek93gQUNBZj-XIh8GUkBmLmTH8pKQw_oul-XYArS4-K-eb6NOcWBPSPW5sB5z6pfAvGV5CkGW-NDPDA',
      items: [
        { name: 'Mahabaleshwar Strawberries', note: 'Sweet hand-sorted berries', qty: '1 punnet', grams: '250 g', icon: 'favorite', tint: 'bg-light-tertiary-container/20 text-light-tertiary' },
        { name: 'Fresh Blueberries', note: 'Antioxidant-rich cluster', qty: '1 punnet', grams: '150 g', icon: 'favorite', tint: 'bg-light-primary-container/20 text-light-primary' },
        { name: 'Chilled Musk Melon', note: 'Pre-cubed & sweet', qty: '1 pack', grams: '400 g', icon: 'nutrition', tint: 'bg-light-secondary-container/20 text-light-secondary' },
      ],
    },
    {
      id: 5,
      slug: 'dragonfruit-lychee-crate',
      category: 'exotic',
      categoryLabel: 'Exotic',
      badgeBg: 'bg-light-tertiary',
      badgeText: 'text-light-on-tertiary',
      name: 'Dragonfruit & Lychee Crate',
      weightLabel: '1.0 kg',
      summary: 'Pink pitaya, Muzaffarpur lychee, starfruit',
      description: '1.0 kg net weight · Chilled exotic crate featuring sweet lychee and vibrant pink dragonfruit.',
      price: 599,
      etaMins: 15,
      rating: 4.92,
      reviews: 95,
      hub: 'Cold-Hub #4 (Indiranagar)',
      featured: false,
      image: 'https://lh3.googleusercontent.com/aida/ALJJyrCQjiLswkf-1maZ0indqY305lZVkYjuRimBf7mCME-7aEnxINpcGRakJqaNhdm48VtdxMmHxWjZ7XWOYR1mGQ6jtuKlaRTctu6Xd1wdPPF0R5WeP7RQlw4Qw64bshHsxVPZXJiENmbUROhmCk7ItcbGV8TNuIFY75hN6YBgLKhZzmUeCJAJHcPAGc4FZw5auq6-nyWLI3irSLu68gbI3__Qy6OS3dfwD3XhdRXIsh5LZc-RqoVphddIzianX6hoei4',
      items: [
        { name: 'Pink Pitaya Dragonfruit', note: 'Vibrant magenta flesh', qty: '2 pcs', grams: '700 g', icon: 'spa', tint: 'bg-light-tertiary-container/20 text-light-tertiary' },
        { name: 'Muzaffarpur Sweet Lychee', note: 'Chilled & fragrant · Bihar', qty: '10 pcs', grams: '250 g', icon: 'eco', tint: 'bg-light-primary-container/20 text-light-primary' },
      ],
    },
  ];

  function getCart() {
    try {
      const raw = localStorage.getItem(CART_STORAGE_KEY);
      if (!raw) {
        // Default starter items matching the quick-commerce demo
        const initial = [
          { boxId: 1, qty: 1 },
          { boxId: 2, qty: 1 },
        ];
        saveCart(initial);
        return initial;
      }
      return JSON.parse(raw);
    } catch {
      return [];
    }
  }

  function saveCart(cart) {
    localStorage.setItem(CART_STORAGE_KEY, JSON.stringify(cart));
  }

  function addToCart(boxId, qty = 1) {
    const cart = getCart();
    const existing = cart.find((item) => item.boxId === Number(boxId));
    if (existing) {
      existing.qty += qty;
    } else {
      cart.push({ boxId: Number(boxId), qty });
    }
    saveCart(cart);
    return cart;
  }

  function updateQty(boxId, delta) {
    const cart = getCart();
    const idx = cart.findIndex((item) => item.boxId === Number(boxId));
    if (idx === -1) return cart;
    cart[idx].qty += delta;
    if (cart[idx].qty <= 0) {
      cart.splice(idx, 1);
    }
    saveCart(cart);
    return cart;
  }

  function clearCart() {
    saveCart([]);
  }

  function getCartSummary() {
    const cart = getCart();
    let count = 0;
    let subtotal = 0;
    const detailed = cart
      .map((entry) => {
        const box = BOXES.find((b) => b.id === entry.boxId);
        if (!box) return null;
        count += entry.qty;
        subtotal += box.price * entry.qty;
        return { ...box, qty: entry.qty, lineTotal: box.price * entry.qty };
      })
      .filter(Boolean);
    return { count, subtotal, items: detailed };
  }

  function getBoxBySlug(slug) {
    return BOXES.find((b) => b.slug === slug) || BOXES[0];
  }

  function formatPrice(amount) {
    return `₹${Math.round(Number(amount)).toLocaleString('en-IN')}`;
  }

  return {
    BOXES,
    getCart,
    addToCart,
    updateQty,
    clearCart,
    getCartSummary,
    getBoxBySlug,
    formatPrice,
  };
})();
