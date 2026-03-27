import 'package:flutter/material.dart';
import 'package:myapp/repo/productsrepo.dart';
import 'package:myapp/screens/bottomnavigation.dart';
import 'package:myapp/screens/splashscreen.dart';
import 'package:myapp/services/productservice.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
    create: (context) => ProductsRepo(ProductService()),
    child:   MaterialApp(
    debugShowCheckedModeBanner: false,
    // home: const SplashScreen())));
    home: const BottomNavigation())));
}
