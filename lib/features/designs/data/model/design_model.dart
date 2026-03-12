class DesignModel {
  final String id;
  final String title;
  final String imageUrl;
  final String? designer;
  final String? description;
  final List<String>? tags;
  final double? price;
  final String? categoryName;

  const DesignModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    this.designer,
    this.description,
    this.tags,
    this.price,
    this.categoryName,
  });

  factory DesignModel.fromJson(Map<String, dynamic> json) {
    return DesignModel(
      id: json['id'] as String,
      title: json['title'] as String,
      imageUrl: json['imageUrl'] as String,
      designer: json['designer'] as String?,
      description: json['description'] as String?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      price: (json['price'] as num?)?.toDouble(),
      categoryName: json['categoryName'] as String?,
    );
  }
}
