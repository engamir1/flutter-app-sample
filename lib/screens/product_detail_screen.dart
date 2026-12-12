import 'package:material_ui/material_ui.dart';

import '../models/product.dart';

/// The detail screen for one product.
class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = Color(product.accent);

    return Scaffold(
      appBar: AppBar(title: Text(product.category)),
      body: ListView(
        children: [
          Container(
            height: 180,
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(child: Icon(Icons.inventory_2_outlined, size: 72, color: accent)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name, style: theme.textTheme.headlineSmall),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, size: 18, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text('${product.rating} rating', style: theme.textTheme.bodyMedium),
                    const SizedBox(width: 16),
                    Icon(
                      product.inStock ? Icons.check_circle : Icons.remove_circle,
                      size: 18,
                      color: product.inStock ? Colors.green : theme.colorScheme.error,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      product.inStock ? 'In stock' : 'Out of stock',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(product.formattedPrice, style: theme.textTheme.headlineMedium),
                const SizedBox(height: 16),
                Text(product.summary, style: theme.textTheme.titleMedium),
                const SizedBox(height: 12),
                Text(product.description, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: product.inStock
                        ? () => ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('${product.name} added to the cart')),
                            )
                        : null,
                    icon: const Icon(Icons.add_shopping_cart),
                    label: Text(product.inStock ? 'Add to cart' : 'Not available'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Back to list'),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
