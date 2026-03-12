class DesignCategoryModel {
  final String id;
  final String name;

  const DesignCategoryModel({required this.id, required this.name});

  factory DesignCategoryModel.fromJson(Map<String, dynamic> json) {
    return DesignCategoryModel(
      id: json['id'] as String,
      name: json['name'] as String,
    );
  }
}
