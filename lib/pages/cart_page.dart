import 'package:flutter/material.dart';
import 'package:flutter_shop_demo/components/my_button.dart';
import 'package:flutter_shop_demo/components/my_drawer.dart';
import 'package:flutter_shop_demo/models/product.dart';
import 'package:provider/provider.dart';

import '../models/shop.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    // 监听provider中数据变化
    final cart = context.watch<Shop>().cart;

    void removedItem(BuildContext context, Product item) {
      // context.read<Shop>().removeFromCart(item);
      // context.read<Shop>().addToCart(product);
      showDialog(
        context: context,
        builder:
            (context) => AlertDialog(
              title: Text('Are you sure remove this?'),
              actions: [
                MaterialButton(
                  onPressed: () => {Navigator.pop(context)},
                  child: Text('Cancel'),
                ),
                MaterialButton(
                  onPressed: () {
                    context.read<Shop>().removeFromCart(item);
                    Navigator.pop(context);
                  },
                  child: Text('Remove'),
                ),
              ],
            ),
      );
    }

    void payNow(BuildContext context) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(title: Text('You can Pay Now')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Cart Page'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      // drawer: MyDrawer(targetRouteShop: '/shop_page', targetRouteCart: ''),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Column(
        children: [
          Expanded(
            child: cart.isEmpty ? Center(child: Text('Your cart is Empty')) : ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {
                final item = cart[index];

                return ListTile(
                  title: Text(item.name),
                  subtitle: Text(item.description),
                  trailing: IconButton(
                    icon: Icon(Icons.remove),
                    onPressed: () => removedItem(context, item),
                  ),
                );
              },
            ),
          ),
          MyButton(child: Text('Pay Now'), onTap: () => payNow(context)),
        ],
      ),
    );
  }
}
