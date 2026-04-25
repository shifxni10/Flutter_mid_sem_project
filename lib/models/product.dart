class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final String imageUrl;
  final String description;
  final double rating;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
    required this.description,
    required this.rating,
  });
}

List<Product> dummyProducts = [
  Product(
    id: '1',
    name: 'Black Linen Shirt',        // men1.jpg - black shirt + beige trousers
    category: 'Men',
    price: 129.99,
    imageUrl: 'assets/images/men1.jpg',
    description: 'Classic black linen shirt with tailored beige trousers',
    rating: 4.5,
  ),
  Product(
    id: '2',
    name: 'Brown Casual Shirt',        // men2.jpg - brown shirt + cream pants
    category: 'Men',
    price: 189.99,
    imageUrl: 'assets/images/men2.jpg',
    description: 'Relaxed brown casual shirt with cream linen trousers',
    rating: 4.3,
  ),
  Product(
    id: '3',
    name: 'Floral Midi Skirt Set',     // women1.jpg - pink cardigan + floral skirt
    category: 'Women',
    price: 149.99,
    imageUrl: 'assets/images/women1.jpg',
    description: 'Pink cashmere cardigan with elegant floral midi skirt',
    rating: 4.9,
  ),
  Product(
    id: '4',
    name: 'Burgundy Drape Blouse',     // women2.jpg - burgundy top + beige wide pants
    category: 'Women',
    price: 349.99,
    imageUrl: 'assets/images/women2.jpg',
    description: 'Elegant burgundy drape blouse with high-waist wide leg trousers',
    rating: 4.7,
  ),
  Product(
    id: '5',
    name: 'Camel Leather Sneakers',    // shoe1.jpg - brown/white sneakers
    category: 'Footwear',
    price: 179.99,
    imageUrl: 'assets/images/shoe1.jpg',
    description: 'Stylish camel and white leather platform sneakers',
    rating: 4.6,
  ),
  Product(
    id: '6',
    name: 'Classic Low-Top Sneakers',  // shoe2.jpg - grey Lacoste sneakers
    category: 'Footwear',
    price: 219.99,
    imageUrl: 'assets/images/shoe2.jpg',
    description: 'Premium grey leather low-top sneakers with white sole',
    rating: 4.5,
  ),
  Product(
    id: '7',
    name: 'Pearl Charm Handbag',       // bag1.jpg - white bag with pearl charm
    category: 'Accessories',
    price: 299.99,
    imageUrl: 'assets/images/bag1.jpg',
    description: 'Elegant white structured handbag with gold pearl bow charm',
    rating: 4.8,
  ),
  Product(
    id: '8',
    name: 'Crown Quartz Watch',        // watch1.jpg - gold/silver luxury watch
    category: 'Accessories',
    price: 399.99,
    imageUrl: 'assets/images/watch1.jpg',
    description: 'Luxury gold and silver quartz watch with diamond accents',
    rating: 4.9,
  ),
];