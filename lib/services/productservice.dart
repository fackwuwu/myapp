import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:myapp/models/products.dart';

class ProductService {
  Future<Products> fetchProducts({int? limit, int? skip}) async {
    var url = Uri.parse('https://dummyjson.com/products');
    if (limit != null || skip != null) {
      final queryParameters = <String, String>{};
      if (limit != null) queryParameters['limit'] = limit.toString();
      if (skip != null) queryParameters['skip'] = skip.toString();
      url = url.replace(queryParameters: queryParameters);
    }

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return Products.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load products');
    }
  }

  Future<Product> fetchProduct({required int id}) async{
    var url = Uri.parse('https://dummyjson.com/products/$id');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return Product.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load product');
    }
  }
}
