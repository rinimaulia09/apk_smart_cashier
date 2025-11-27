import 'package:flutter/material.dart';
import 'package:apk_smart_cashier/widgets/custom_app_bar.dart';
import 'package:apk_smart_cashier/widgets/product_card.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  // Sample product data - in a real app, this would come from the API
  final List<Map<String, dynamic>> _products = [
    {
      'id': 1,
      'name': 'Indomie Goreng',
      'price': 3500,
      'barcode': '1234567890128',
      'stock': 50,
    },
    {
      'id': 2,
      'name': 'Minyak Goreng Filma',
      'price': 15000,
      'barcode': '2345678901234',
      'stock': 30,
    },
    {
      'id': 3,
      'name': 'Susu Ultra Milk',
      'price': 7500,
      'barcode': '3456789012345',
      'stock': 25,
    },
    {
      'id': 4,
      'name': 'Kopi Kapal Api',
      'price': 4500,
      'barcode': '4567890123456',
      'stock': 40,
    },
    {
      'id': 5,
      'name': 'Gula Pasir Gulaku',
      'price': 12500,
      'barcode': '5678901234567',
      'stock': 20,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Products',
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // Products list
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.85,
                ),
                itemCount: _products.length,
                itemBuilder: (context, index) {
                  final product = _products[index];
                  return ProductCard(
                    name: product['name'],
                    price: product['price'].toString(),
                    barcode: product['barcode'],
                    stock: product['stock'],
                    onTap: () {
                      // Handle product tap
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add new product
        },
        backgroundColor: Colors.blue[700],
        child: const Icon(Icons.add),
      ),
    );
  }
}