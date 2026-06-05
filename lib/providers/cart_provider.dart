import 'package:flutter/foundation.dart';

class CartItem {
  final String id;
  final String name;
  final String weight;
  final String imageUrl;
  final double price;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.weight,
    required this.imageUrl,
    required this.price,
    required this.quantity,
  });
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [
    CartItem(
      id: '1',
      name: 'Strawberry Chocolate',
      weight: '100g • Swiss Origin',
      imageUrl: 'assets/strawberry_chocolate.png',
      quantity: 2,
      price: 45000,
    ),
    CartItem(
      id: '2',
      name: 'Biscuit Choco',
      weight: '200g • Produk Lokal',
      imageUrl: 'assets/biscuit_choco.png',
      quantity: 1,
      price: 28000,
    ),
    CartItem(
      id: '3',
      name: 'Dark Chocolate',
      weight: '150g • 72% Cocoa',
      imageUrl: 'assets/dark_chocolate.png',
      quantity: 1,
      price: 35000,
    ),
  ];

  List<CartItem> get items => List.unmodifiable(_items);
  int get itemCount => _items.length;
  double get subtotal =>
      _items.fold(0, (sum, item) => sum + item.price * item.quantity);
  double get discount => -15000;
  double get ongkir => 10000;
  double get total => subtotal + discount + ongkir;

  void increment(String id) {
    final item = _items.firstWhere((e) => e.id == id);
    item.quantity++;
    notifyListeners();
  }

  void decrement(String id) {
    final item = _items.firstWhere((e) => e.id == id);
    if (item.quantity > 1) {
      item.quantity--;
      notifyListeners();
    }
  }

  void removeItem(String id) {
    _items.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void addItem(CartItem newItem) {
    final existing = _items.cast<CartItem?>().firstWhere(
          (e) => e?.id == newItem.id,
          orElse: () => null,
        );
    if (existing != null) {
      existing.quantity++;
    } else {
      _items.add(newItem);
    }
    notifyListeners();
  }
}