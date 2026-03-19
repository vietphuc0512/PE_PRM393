import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/product.dart';
import '../providers/product_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: provider.favorites.isEmpty
          ? const Center(
        child: Text(
          'No favorite products yet 💔',
          style: TextStyle(fontSize: 16),
        ),
      )
          : ListView.builder(
        itemCount: provider.favorites.length,
        itemBuilder: (context, index) {
          final product = provider.favorites[index];
          return FavoriteItem(product: product);
        },
      ),
    );
  }
}

class FavoriteItem extends StatelessWidget {
  final Product product;

  const FavoriteItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ProductProvider>();

    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1C2C),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Image.network(product.thumbnail, width: 60),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.title,
                    style:
                    const TextStyle(fontWeight: FontWeight.bold)),
                Text('\$${product.price}'),
              ],
            ),
          ),

          IconButton(
            onPressed: () {
              provider.toggleFavorite(product);
            },
            icon: const Icon(Icons.delete, color: Colors.red),
          )
        ],
      ),
    );
  }
}