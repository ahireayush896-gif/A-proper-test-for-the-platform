import '../models/cart_item_model.dart';
import '../../catalog/models/product_model.dart';

class CartService {
  final List<CartItemModel> _items = [];

  List<CartItemModel> getItems() {
    return List.unmodifiable(_items);
  }

  void addItem(ProductModel product, {int quantity = 1}) {
    final existingIndex = _items.indexWhere((item) => item.product.id == product.id);
    if (existingIndex >= 0) {
      _items[existingIndex].quantity += quantity;
    } else {
      _items.add(CartItemModel(product: product, quantity: quantity));
    }
  }

  void removeItem(String productId) {
    _items.removeWhere((item) => item.product.id == productId);
  }

  void updateQuantity(String productId, int quantity) {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index].quantity = quantity;
      }
    }
  }

  void clearCart() {
    _items.clear();
  }

  double getSubtotal() {
    return _items.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  int getTotalItemCount() {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }
}
