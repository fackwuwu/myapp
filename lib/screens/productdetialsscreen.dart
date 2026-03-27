import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myapp/models/products.dart';
import 'package:myapp/repo/productsrepo.dart';
import 'package:provider/provider.dart';

class ProductDetailsScreen extends StatefulWidget {
  final int productId;
  const ProductDetailsScreen({super.key, required this.productId});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  Product? productData;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchProductDetails();
  }

  void _fetchProductDetails() async {
    try {
      print("fetching data");
      errorMessage = '';
      productData = null;
      productData = await Provider.of<ProductsRepo>(
        context,
        listen: false,
      ).getProduct(widget.productId);
      print("fetched data ${productData!.id}");
    } catch (error) {
      errorMessage = error.toString();
      print("Error ${error.toString()}");
    } finally {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    if (productData == null) {
      return Scaffold(
        appBar: AppBar(title: Text("Loading...")),
        body: Center(child: CircularProgressIndicator()),
      );
    } else {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            productData!.title,
          ), // Assuming 'name' is a field in your API response
        ),
        body: Center(
          child: Column(
            children: [
              Image.network(productData!.images[0], height: 200, width: 200),
              Text("Product Details: ${productData!.description}"),
            ],
          ), // Assuming 'description' is a field
        ),
      );
    }
  }
}
