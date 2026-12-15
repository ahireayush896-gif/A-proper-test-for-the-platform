import 'package:flutter/foundation.dart';
import '../models/cart_item_model.dart';
import '../services/cart_service.dart';
import '../../catalog/models/product_model.dart';

class CartViewModel extends ChangeNotifier {
  final CartService _cartService;

  CartViewModel({CartService? cartService})
      : _cartService = cartService ?? CartService();

  List<CartItemModel> get items => _cartService.getItems();
  double get subtotal => _cartService.getSubtotal();
  double get tax => subtotal * 0.08; // 8% estimated tax
  double get shipping => items.isEmpty ? 0.0 : 10.0;
  double get total => subtotal + tax + shipping;
  int get totalItemCount => _cartService.getTotalItemCount();

  void addToCart(ProductModel product, {int quantity = 1}) {
    _cartService.addItem(product, quantity: quantity);
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _cartService.removeItem(productId);
    notifyListeners();
  }

  void updateQuantity(String productId, int quantity) {
    _cartService.updateQuantity(productId, quantity);
    notifyListeners();
  }

  void clearCart() {
    _cartService.clearCart();
    notifyListeners();
  }
}
