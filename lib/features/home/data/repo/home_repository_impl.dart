import 'package:podx_flutter/core/error/failures.dart';
import 'package:podx_flutter/core/network/interfaces/api_result.dart';
import 'package:podx_flutter/features/home/data/model/home_data_model.dart';
import 'package:podx_flutter/features/home/data/repo/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  @override
  Future<ApiResult<HomeDataModel>> getHomeData() async {
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      final data = HomeDataModel(
        trendingDesigns: [
          HomeItemModel(
            title: 'Minimalist Wave',
            designer: 'By ArtX',
            imageUrl: 'https://picsum.photos/seed/design1/400',
          ),
          HomeItemModel(
            title: 'Neon Samurai',
            designer: 'By CyberArt',
            imageUrl: 'https://picsum.photos/seed/design2/400',
          ),
          HomeItemModel(
            title: 'Space Explorer',
            designer: 'By AstroDesign',
            imageUrl: 'https://picsum.photos/seed/design3/400',
          ),
          HomeItemModel(
            title: 'Retro Gaming',
            designer: 'By PixelMaster',
            imageUrl: 'https://picsum.photos/seed/design4/400',
          ),
        ],
        featuredCollections: [
          HomeItemModel(
            title: 'Anime Core',
            subtitle: 'The ultimate otaku collection',
            imageUrl: 'https://picsum.photos/seed/collection1/600/400',
          ),
          HomeItemModel(
            title: 'Gamer Mode',
            subtitle: 'Level up your style',
            imageUrl: 'https://picsum.photos/seed/collection2/600/400',
          ),
          HomeItemModel(
            title: 'Coding Vibe',
            subtitle: 'For the dev community',
            imageUrl: 'https://picsum.photos/seed/collection3/600/400',
          ),
        ],
        newArrivals: [
          HomeItemModel(
            title: 'PodX Signature Tee',
            price: '350 EGP',
            imageUrl: 'https://picsum.photos/seed/arrival1/400',
          ),
          HomeItemModel(
            title: 'Tech Nomad Phone Case',
            price: '250 EGP',
            imageUrl: 'https://picsum.photos/seed/arrival2/400',
          ),
          HomeItemModel(
            title: 'Creative Mug',
            price: '150 EGP',
            imageUrl: 'https://picsum.photos/seed/arrival3/400',
          ),
          HomeItemModel(
            title: 'Canvas Tote Bag',
            price: '200 EGP',
            imageUrl: 'https://picsum.photos/seed/arrival4/400',
          ),
        ],
        readyMadeHoodies: [
          HomeItemModel(
            title: 'Essential Black Hoodie',
            price: '750 EGP',
            imageUrl: 'https://picsum.photos/seed/hoodie1/400',
          ),
          HomeItemModel(
            title: 'Premium White Hoodie',
            price: '800 EGP',
            imageUrl: 'https://picsum.photos/seed/hoodie2/400',
          ),
          HomeItemModel(
            title: 'Signature Navy Hoodie',
            price: '700 EGP',
            imageUrl: 'https://picsum.photos/seed/hoodie3/400',
          ),
        ],
        banners: [
          HomeItemModel(
            title: 'New Anime Collection',
            subtitle: 'Get 20% off on all T-shirts',
            imageUrl: 'https://picsum.photos/seed/banner1/800/400',
          ),
          HomeItemModel(
            title: 'Design Your Own Hoodie',
            subtitle: 'Premium cotton, high-quality printing',
            imageUrl:
                'https://thumbs.dreamstime.com/b/hoodie-design-logo-vector-template-hoodie-design-logo-vector-template-hoodie-design-logo-vector-template-168128362.jpg',
          ),
        ],
        categories: [
          HomeItemModel(title: 'Anime', subtitle: '🎨'),
          HomeItemModel(title: 'Gaming', subtitle: '🎮'),
          HomeItemModel(title: 'Music', subtitle: '🎵'),
          HomeItemModel(title: 'Vintage', subtitle: '🎞️'),
          HomeItemModel(title: 'Sports', subtitle: '⚽'),
        ],
      );

      return ApiResult.success(data);
    } catch (e) {
      return ApiResult.failure(UnknownFailure(message: e.toString()));
    }
  }
}
