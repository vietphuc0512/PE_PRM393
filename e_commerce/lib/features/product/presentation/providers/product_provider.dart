import 'package:flutter/material.dart';

import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/entities/cart_item.dart';

class ProductProvider extends ChangeNotifier {
  final GetProducts getProducts;

  ProductProvider(this.getProducts);

  // STATE
  List<Product> products = [];
  List<Product> favorites = [];
  List<CartItem> cart = [];

  bool isLoading = false;

  // FETCH PRODUCTS
  Future<void> fetchProducts() async {
    isLoading = true;
    notifyListeners();

    products = await getProducts();

    isLoading = false;
    notifyListeners();
  }

  // ==================== FAVORITE ====================

  void toggleFavorite(Product product) {
    final index =
    favorites.indexWhere((item) => item.id == product.id);

    if (index != -1) {
      favorites.removeAt(index);
    } else {
      favorites.add(product);
    }

    notifyListeners();
  }

  bool isFavorite(Product product) {
    return favorites.any((item) => item.id == product.id);
  }

  // ==================== CART ====================

  void addToCart(Product product) {
    final index =
    cart.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      cart[index].quantity++;
    } else {
      cart.add(CartItem(product: product));
    }

    notifyListeners();
  }

  void increaseQuantity(CartItem item) {
    item.quantity++;
    notifyListeners();
  }

  void decreaseQuantity(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      cart.remove(item);
    }
    notifyListeners();
  }

  double get totalPrice {
    return cart.fold(
      0,
          (sum, item) => sum + item.product.price * item.quantity,
    );
  }
}