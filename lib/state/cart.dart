import 'package:flutter/foundation.dart';
import '../models/product.dart';

class CartItem {
  final Product product;
  final String finish;
  final String storage;
  final int unitPrice;
  int quantity;

  CartItem({
    required this.product,
    required this.finish,
    required this.storage,
    required this.unitPrice,
    this.quantity = 1,
  });

  String get id => '${product.id}|$finish|$storage';
  int get lineTotal => unitPrice * quantity;
}

class Cart extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  int get subtotal => _items.fold(0, (sum, item) => sum + item.lineTotal);

  /// All orders are delivered free in Kampala.
  int get deliveryFee => 0;
  int get total => subtotal + deliveryFee;

  void add(Product product, {
    required String finish,
    required String storage,
    required int unitPrice,
    int quantity = 1,
  }) {
    final key = '${product.id}|$finish|$storage';
    for (final item in _items) {
      if (item.id == key) {
        item.quantity += quantity;
        notifyListeners();
        return;
      }
    }
    _items.add(CartItem(
      product: product,
      finish: finish,
      storage: storage,
      unitPrice: unitPrice,
      quantity: quantity,
    ));
    notifyListeners();
  }

  void changeQuantity(String id, int delta) {
    for (final item in _items) {
      if (item.id == id) {
        item.quantity = (item.quantity + delta).clamp(1, 10);
        notifyListeners();
        return;
      }
    }
  }

  void remove(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
