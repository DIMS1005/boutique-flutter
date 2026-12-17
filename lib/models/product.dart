class Product {
  final int id;
  final String title;
  final double price;
  final String category;
  final String image;
  final double rate;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.image,
    required this.rate,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final rating = json['rating'] as Map<String, dynamic>?;

    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      category: json['category'] as String,
      image: json['image'] as String,
      rate: (rating?['rate'] as num?)?.toDouble() ?? 0,
    );
  }
}