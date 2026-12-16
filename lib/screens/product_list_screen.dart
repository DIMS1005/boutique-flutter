import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/product_api.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ListeState();
}

class _ListeState extends State<ProductListScreen> {
  late Future<List<Product>> produitsFuture;

  @override
  void initState() {
    super.initState();
    produitsFuture = ProductApi().fetchAll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ma Boutique'),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Product>>(
        future: produitsFuture,
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Erreur : ${snapshot.error}'),
            );
          }

          final produits = snapshot.data ?? [];

          if (produits.isEmpty) {
            return const Center(
              child: Text('Aucun produit disponible'),
            );
          }

          return ListView.builder(
            itemCount: produits.length,
            itemBuilder: (context, index) {
              final produit = produits[index];

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  leading: Image.network(
                    produit.image,
                    width: 60,
                    height: 60,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.image_not_supported);
                    },
                  ),
                  title: Text(produit.title),
                  subtitle: Text(
                    '${produit.price.toStringAsFixed(2)} \$',
                  ),
                  trailing: Text('⭐ ${produit.rate}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}