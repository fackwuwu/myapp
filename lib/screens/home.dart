import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:myapp/models/products.dart';
import 'package:myapp/repo/productsrepo.dart';
import 'package:myapp/screens/productdetialsscreen.dart';
import 'package:myapp/services/productservice.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(title: Text("Hellow world"), centerTitle: true),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Consumer<ProductsRepo>(
              builder: (context, productService, child) {
                if (productService.isLoading) {
                  return Center(child: CircularProgressIndicator());
                } else if (!productService.errorMessage.isEmpty) {
                  return Center(
                    child: Text("Error : ${productService.errorMessage}"),
                  );
                } else if (productService.products.isEmpty) {
                  return Center(
                    child: Text(
                      "No products found",
                      style: TextStyle(fontSize: 20),
                    ),
                  );
                }
                return ListView.builder(
                  itemCount: productService.products.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final Product product = productService.products[index];
                    return Container(
                      constraints: BoxConstraints(maxWidth: 500, minWidth: 100),
                      decoration: BoxDecoration(color: Colors.purple.shade50),
                      width: 300,
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailsScreen(productId: product.id),
                            ),
                          );
                        },
                        splashColor: Colors.amber.withAlpha(20),
                        child: Column(
                          children: [
                            if (product.images.isNotEmpty)
                              Image.network(
                                product.images[0],
                                width: 100,
                                height: 100,
                              )
                            else
                              Placeholder(),
                            ListTile(
                              title: Text(product.title),
                              subtitle: Text(product.price.toString()),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
