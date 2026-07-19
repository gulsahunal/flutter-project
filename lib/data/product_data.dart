import '../models/product.dart';

// Uygulama için kullanılan basit yerel ürün listesi.
const List<Product> products = [
  Product(
    id: 1,
    name: 'Kablosuz Kulaklık',
    description: 'Günlük kullanım için hafif ve rahat kablosuz kulaklık.',
    imageUrl: 'https://picsum.photos/seed/headphones/600/600',
    price: 899.90,
  ),
  Product(
    id: 2,
    name: 'Akıllı Saat',
    description:
        'Adımlarınızı ve günlük aktivitelerinizi takip eden akıllı saat.',
    imageUrl: 'https://picsum.photos/seed/smartwatch/600/600',
    price: 1499.90,
  ),
  Product(
    id: 3,
    name: 'Minimal Sırt Çantası',
    description:
        'Şehir hayatı için kullanışlı, sade ve dayanıklı sırt çantası.',
    imageUrl: 'https://picsum.photos/seed/backpack/600/600',
    price: 649.90,
  ),
  Product(
    id: 4,
    name: 'Masa Lambası',
    description:
        'Çalışma alanınıza sıcak ve modern bir ışık katan masa lambası.',
    imageUrl: 'https://picsum.photos/seed/desklamp/600/600',
    price: 429.90,
  ),
  Product(
    id: 5,
    name: 'Seramik Kupa',
    description: 'Kahve ve çay keyfiniz için sade tasarımlı seramik kupa.',
    imageUrl: 'https://picsum.photos/seed/mug/600/600',
    price: 179.90,
  ),
  Product(
    id: 6,
    name: 'Spor Ayakkabı',
    description: 'Hafif yapısı sayesinde gün boyu konfor sunan spor ayakkabı.',
    imageUrl: 'https://picsum.photos/seed/sneakers/600/600',
    price: 1199.90,
  ),
];
