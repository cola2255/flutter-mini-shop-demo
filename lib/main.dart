import 'package:flutter/material.dart';
import 'package:flutter_shop_demo/pages/cart_page.dart';
import 'package:flutter_shop_demo/pages/intro_page.dart' show IntroPage;
import 'package:flutter_shop_demo/pages/shop_page.dart';
import 'package:flutter_shop_demo/themes/light_mode.dart';
import 'package:provider/provider.dart';
import 'models/shop.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create:(context) => Shop(),
      child:const MyApp()
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightMode,
      home: IntroPage(),
      routes: {
        '/intro_page': (context) => IntroPage(),
        '/shop_page': (context) => ShopPage(),
        '/cart_page': (context) => CartPage(),
      },
    );
  }
}
