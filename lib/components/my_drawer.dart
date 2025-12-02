import 'package:flutter/material.dart';

import 'my_list_tile.dart';

class MyDrawer extends StatelessWidget {
  final String? targetRouteShop;
  final String? targetRouteCart;
  const MyDrawer({
    super.key,
    required this.targetRouteShop,
    required this.targetRouteCart,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              //  header -> logo
              DrawerHeader(
                child: Icon(
                  Icons.shopping_bag,
                  size: 72,
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
              ),
              SizedBox(height: 25),
              //  shop title
              MyListTile(
                icon: Icons.home,
                text: 'Shop',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, targetRouteShop!);
                },
              ),
              //  cart title
              MyListTile(
                icon: Icons.shopping_cart,
                text: 'Cart',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, targetRouteCart!);
                },
              ),
            ],
          ),
          //  Exit
          Padding(
            padding: const EdgeInsets.only(bottom: 25),
            child: MyListTile(
              icon: Icons.logout,
              text: 'Exit',
              onTap:
                  () => Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/intro_page',
                    (route) => false,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
