import '../models/product_model.dart';

class CatalogService {
  final List<ProductModel> _mockProducts = [
    ProductModel(
      id: 'p1',
      name: 'Wireless Noise-Cancelling Headphones',
      description: 'Immersive premium sound with active noise cancellation, 30-hour battery life, and plush memory foam ear cushions.',
      price: 299.99,
      imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&auto=format&fit=crop&q=80',
      category: 'Electronics',
      rating: 4.8,
    ),
    ProductModel(
      id: 'p2',
      name: 'Ergonomic Mechanical Keyboard',
      description: 'Custom tactile switches, RGB per-key backlighting, and an aircraft-grade aluminum chassis for supreme typing experience.',
      price: 149.50,
      imageUrl: 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=600&auto=format&fit=crop&q=80',
      category: 'Electronics',
      rating: 4.6,
    ),
    ProductModel(
      id: 'p3',
      name: 'Minimalist Leather Backpack',
      description: 'Crafted from full-grain genuine leather with a dedicated 15-inch laptop sleeve and weather-resistant interior lining.',
      price: 189.00,
      imageUrl: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&auto=format&fit=crop&q=80',
      category: 'Accessories',
      rating: 4.9,
    ),
    ProductModel(
      id: 'p4',
      name: 'Smart Fitness Tracker Watch',
      description: 'Continuous heart rate monitoring, built-in GPS, blood oxygen tracking, and 7-day battery endurance.',
      price: 199.99,
      imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&auto=format&fit=crop&q=80',
      category: 'Wearables',
      rating: 4.7,
    ),
    ProductModel(
      id: 'p5',
      name: 'Handcrafted Ceramic Coffee Mug',
      description: 'Matte glazed stoneware mug designed to keep your pour-over coffee piping hot during long work sessions.',
      price: 24.00,
      imageUrl: 'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=600&auto=format&fit=crop&q=80',
      category: 'Home',
      rating: 4.5,
    ),
    ProductModel(
      id: 'p6',
      name: 'Ultra-Slim Portable Power Bank',
      description: '20,000mAh capacity with 65W Power Delivery fast charging for laptops, tablets, and smartphones simultaneously.',
      price: 79.99,
      imageUrl: 'https://images.unsplash.com/photo-1609592424104-97d4c427389a?w=600&auto=format&fit=crop&q=80',
      category: 'Electronics',
      rating: 4.8,
    ),
  ];

  Future<List<ProductModel>> fetchProducts() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _mockProducts;
  }

  Future<ProductModel?> fetchProductById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _mockProducts.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }
}
