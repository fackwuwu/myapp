import 'package:flutter/material.dart';
import 'package:myapp/models/products.dart';
import 'package:myapp/services/productservice.dart';
import 'dart:collection';

class ProductsRepo extends ChangeNotifier {
  final ProductService _productService;
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  String _errorMessage = '';
  String get errorMessage => _errorMessage;
  List<Product> _products = [];
  UnmodifiableListView<Product> get products => UnmodifiableListView(_products);

  ProductsRepo(this._productService);

  Future<void> loadProducts() async {
    try {
      _isLoading = true;
      final response = await _productService.fetchProducts();
      _products = response.products;
      _errorMessage = '';
    } catch (error) {
      _errorMessage = error.toString();
    } finally {
      _isLoading = false;
    }

    notifyListeners();
  }

  Future<Product> getProduct(int id) async {
    try {
      final response = await _productService.fetchProduct(id: id);
      print("response ${response.toString()}");
      return response;
    } catch (error) {
      print("error");
      rethrow;
    }
  }
}
