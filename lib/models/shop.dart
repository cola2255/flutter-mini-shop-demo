// 定义Shop类
import 'package:flutter/cupertino.dart';
import 'package:flutter_shop_demo/models/product.dart';

class Shop extends ChangeNotifier {
  // products for sale
  final List<Product> _shop = [
    Product(
      name: 'Product 1',
      price: 244.44,
      description: 'Item description... more and more description...',
    ),
    Product(
      name: 'Product 2',
      price: 244.44,
      description: 'Item description...',
    ),
    Product(
      name: 'Product 3',
      price: 244.44,
      description: 'Item description...',
    ),
    Product(
      name: 'Product 4',
      price: 244.44,
      description: 'Item description...',
    ),
  ];

  // user cart
  List<Product> _cart = [];

  // get product cart  method-1
  List<Product> get shop {
    return _shop;
  }

  // get user cart  method-2
  List<Product> get cart => _cart;

  // add item to cart
  void addToCart(Product item) {
    _cart.add(item);
    notifyListeners();
  }

  // remove item from cart
  void removeFromCart(Product item) {
    _cart.remove(item);
    notifyListeners();
  }
}
