class ProductModel {
  final int id;
  final String title;
  final double price;
  final String image;
  final String brand;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    required this.brand,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'] ?? '',
      price: (json['price'] as num).toDouble(),
      image: json['images'] != null && json['images'].isNotEmpty
          ? json['images'][0]
          : '',
      brand: json['category'] != null
          ? json['category']['name']
          : 'Unknown',
    );
  }
}