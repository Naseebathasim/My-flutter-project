const admin = require('firebase-admin');

const keyPath = process.argv[2] || process.env.GOOGLE_APPLICATION_CREDENTIALS;

if (!keyPath) {
  console.error('Usage: node tools/seed_products.js <service-account-key.json>');
  process.exit(1);
}

const serviceAccount = require(keyPath);

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount),
});

const db = admin.firestore();
const timestamp = admin.firestore.FieldValue.serverTimestamp();

const categories = [
  {
    name: 'Hoodies',
    basePrice: 64,
    imageKeyword: 'hoodie',
    products: [
      'FlexMode Hoodie',
      'Studio Zip Hoodie',
      'Cloudline Pullover',
      'Urban Arch Hoodie',
      'Oversized Fleece Hoodie',
      'Midnight Logo Hoodie',
      'Washed Rib Hoodie',
      'Contour Crop Hoodie',
      'Utility Pocket Hoodie',
      'Luxe Terry Hoodie',
      'Graphite Street Hoodie',
      'Softline Half-Zip',
      'Atelier Script Hoodie',
      'Boxy Thermal Hoodie',
      'Essential Campus Hoodie',
      'Lavender Drop Hoodie',
      'Heavyweight Lounge Hoodie',
      'Neo Classic Hoodie',
      'Panelled Sport Hoodie',
      'Signature Everyday Hoodie',
    ],
  },
  {
    name: 'Tees',
    basePrice: 28,
    imageKeyword: 'tshirt',
    products: [
      'Logo Graphic Tee',
      'Box Fit Cotton Tee',
      'Archive Stamp Tee',
      'Minimal Crew Tee',
      'Washed Oversize Tee',
      'Digital Atelier Tee',
      'Everyday Rib Tee',
      'Cropped Baby Tee',
      'Heavy Jersey Tee',
      'Monochrome Label Tee',
      'Editorial Print Tee',
      'Soft Touch V-Neck',
      'Essential Longline Tee',
      'Studio Pocket Tee',
      'Vintage Wash Tee',
      'Contrast Neck Tee',
      'Relaxed Stripe Tee',
      'Luxe Modal Tee',
      'Core Crewneck Tee',
      'Street Poster Tee',
    ],
  },
  {
    name: 'Shirts',
    basePrice: 52,
    imageKeyword: 'shirt',
    products: [
      'Oversized Linen Shirt',
      'Satin Camp Shirt',
      'Crisp Poplin Shirt',
      'Relaxed Oxford Shirt',
      'Studio Collar Shirt',
      'Soft Stripe Shirt',
      'Utility Overshirt',
      'Cropped Button Shirt',
      'Sheer Organza Shirt',
      'Boxy Denim Shirt',
      'Minimal Pocket Shirt',
      'Resort Rayon Shirt',
      'Pleated Back Shirt',
      'Tailored Cotton Shirt',
      'Washed Twill Shirt',
      'Layered Hem Shirt',
      'Monogram Shirt',
      'Short Sleeve Camp Shirt',
      'Structured Work Shirt',
      'Fluid Drape Shirt',
    ],
  },
  {
    name: 'Jackets',
    basePrice: 92,
    imageKeyword: 'jacket',
    products: [
      'Denim Trucker Jacket',
      'Cropped Moto Jacket',
      'Quilted Studio Jacket',
      'Utility Cargo Jacket',
      'Oversized Bomber',
      'Tech Shell Jacket',
      'Sculpted Blazer Jacket',
      'Washed Canvas Jacket',
      'Faux Leather Jacket',
      'Minimal Rain Jacket',
      'Archive Varsity Jacket',
      'Boxy Wool Jacket',
      'Linen Safari Jacket',
      'Padded Flight Jacket',
      'Zip Front Shacket',
      'Street Coach Jacket',
      'Tailored Crop Blazer',
      'Layered Field Jacket',
      'Soft Suede Jacket',
      'Signature Wrap Jacket',
    ],
  },
  {
    name: 'Pants',
    basePrice: 58,
    imageKeyword: 'pants',
    products: [
      'Wide Leg Cargo Pant',
      'Tailored Pleat Trouser',
      'Relaxed Denim Pant',
      'Studio Track Pant',
      'Satin Lounge Pant',
      'Utility Parachute Pant',
      'High Rise Straight Pant',
      'Rib Knit Flare Pant',
      'Cropped Work Pant',
      'Soft Barrel Pant',
      'Minimal Suit Trouser',
      'Washed Canvas Pant',
      'Tapered Jogger',
      'Fluid Palazzo Pant',
      'Patch Pocket Pant',
      'Vegan Leather Pant',
      'Contour Ponte Pant',
      'Everyday Chino Pant',
      'Drawcord Cargo Pant',
      'Signature Street Pant',
    ],
  },
  {
    name: 'Accessories',
    basePrice: 22,
    imageKeyword: 'fashion-accessory',
    products: [
      'Studio Leather Bag',
      'Brutalist Chain Necklace',
      'Minimal Logo Cap',
      'Soft Rib Beanie',
      'Sculpted Hoop Earrings',
      'Everyday Crossbody',
      'Metallic Card Holder',
      'Monogram Silk Scarf',
      'Chunky Knit Tote',
      'Signature Sunglasses',
      'Utility Belt Bag',
      'Layered Ring Set',
      'Luxe Hair Claw',
      'Canvas Market Tote',
      'Polished Buckle Belt',
      'Pearl Drop Earrings',
      'Travel Makeup Pouch',
      'Studio Sock Pack',
      'Wide Headband',
      'Archive Charm Bracelet',
    ],
  },
];

const palettes = [
  ['#000000', '#FFFFFF', '#E6C7F1'],
  ['#1F2937', '#C6C6C6', '#F4F4F5'],
  ['#111827', '#B08968', '#F5EFE6'],
  ['#2F3A32', '#D8B4A0', '#FFFFFF'],
  ['#0F172A', '#E3E2E2', '#9CA3AF'],
];

const sizesByCategory = {
  Accessories: ['ONE SIZE'],
  default: ['XS', 'S', 'M', 'L', 'XL'],
};

function slug(value) {
  return value
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/(^-|-$)/g, '');
}

function imageKeywordFor(categoryName, productName, fallbackKeyword) {
  if (categoryName !== 'Accessories') {
    return fallbackKeyword;
  }

  const name = productName.toLowerCase();

  if (name.includes('bag') || name.includes('tote') || name.includes('crossbody')) {
    return 'handbag';
  }
  if (
    name.includes('necklace') ||
    name.includes('earrings') ||
    name.includes('ring') ||
    name.includes('bracelet')
  ) {
    return 'jewelry';
  }
  if (name.includes('cap') || name.includes('beanie') || name.includes('headband')) {
    return 'hat';
  }
  if (name.includes('sunglasses')) {
    return 'sunglasses';
  }
  if (name.includes('belt')) {
    return 'belt';
  }
  if (name.includes('scarf')) {
    return 'scarf';
  }
  if (name.includes('sock')) {
    return 'socks';
  }
  if (name.includes('pouch')) {
    return 'pouch';
  }

  return fallbackKeyword;
}

function productImageUrl(category, name, categoryIndex, number) {
  const keyword = imageKeywordFor(category.name, name, category.imageKeyword);
  const lock = categoryIndex * 100 + number;

  return `https://loremflickr.com/900/1200/${encodeURIComponent(keyword)}?lock=${lock}`;
}

function buildProducts() {
  const products = [];

  categories.forEach((category, categoryIndex) => {
    category.products.forEach((name, index) => {
      const number = index + 1;
      const price = category.basePrice + index * 3 + categoryIndex * 2 + 0.99;
      const docId = `${slug(category.name)}-${String(number).padStart(2, '0')}`;

      products.push({
        id: docId,
        name,
        category: category.name,
        description: `${name} from the LEEZZA ${category.name.toLowerCase()} edit, designed for polished everyday styling.`,
        price: Number(price.toFixed(2)),
        imageUrl: productImageUrl(category, name, categoryIndex, number),
        colors: palettes[(index + categoryIndex) % palettes.length],
        sizes: sizesByCategory[category.name] || sizesByCategory.default,
        stock: 18 + index,
        sku: `LZ-${slug(category.name).toUpperCase()}-${String(number).padStart(3, '0')}`,
        sortOrder: categoryIndex * 100 + number,
        isActive: true,
        createdAt: timestamp,
        updatedAt: timestamp,
      });
    });
  });

  return products;
}

async function deleteCollection(collectionPath, batchSize = 250) {
  const collectionRef = db.collection(collectionPath);
  const snapshot = await collectionRef.limit(batchSize).get();

  if (snapshot.empty) {
    return 0;
  }

  const batch = db.batch();
  snapshot.docs.forEach((doc) => batch.delete(doc.ref));
  await batch.commit();

  return snapshot.size + (await deleteCollection(collectionPath, batchSize));
}

async function seedProducts() {
  const products = buildProducts();
  const deleted = await deleteCollection('products');

  let batch = db.batch();
  let operations = 0;

  for (const product of products) {
    const { id, ...data } = product;
    batch.set(db.collection('products').doc(id), data);
    operations += 1;

    if (operations === 450) {
      await batch.commit();
      batch = db.batch();
      operations = 0;
    }
  }

  if (operations > 0) {
    await batch.commit();
  }

  console.log(`Deleted ${deleted} old product documents.`);
  console.log(`Seeded ${products.length} products across ${categories.length} categories.`);
}

seedProducts()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
