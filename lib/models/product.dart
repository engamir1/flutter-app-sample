/// The data model behind one catalogue entry.
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.summary,
    required this.description,
    required this.rating,
    required this.inStock,
    required this.accent,
  });

  final int id;
  final String name;
  final String category;

  /// Price in US dollars.
  final double price;
  final String summary;
  final String description;
  final double rating;
  final bool inStock;

  /// Base colour used for the list thumbnail and the detail header.
  final int accent;

  /// Price formatted for display, e.g. `$1,299.00`.
  String get formattedPrice {
    final whole = price.floor();
    final cents = ((price - whole) * 100).round().toString().padLeft(2, '0');
    final grouped = whole.toString().replaceAllMapped(
          RegExp(r'(\d)(?=(\d{3})+$)'),
          (match) => '${match[1]},',
        );
    return '\$$grouped.$cents';
  }
}
