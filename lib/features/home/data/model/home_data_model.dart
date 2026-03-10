class HomeDataModel {
  final List<HomeItemModel> trendingDesigns;
  final List<HomeItemModel> featuredCollections;
  final List<HomeItemModel> newArrivals;
  final List<HomeItemModel> readyMadeHoodies;
  final List<HomeItemModel> banners;
  final List<HomeItemModel> categories;

  HomeDataModel({
    required this.trendingDesigns,
    required this.featuredCollections,
    required this.newArrivals,
    required this.readyMadeHoodies,
    required this.banners,
    required this.categories,
  });
}

class HomeItemModel {
  final String title;
  final String? subtitle;
  final String? designer;
  final String? price;
  final String? imageUrl;

  HomeItemModel({
    required this.title,
    this.subtitle,
    this.designer,
    this.price,
    this.imageUrl,
  });

  factory HomeItemModel.fromJson(Map<String, dynamic> json) {
    return HomeItemModel(
      title: json['title'] ?? '',
      subtitle: json['subtitle'],
      designer: json['designer'],
      price: json['price'],
      imageUrl: json['imageUrl'] ?? '',
    );
  }
}
