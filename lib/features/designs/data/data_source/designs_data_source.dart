import '../model/design_model.dart';
import '../model/design_category_model.dart';

abstract class DesignsDataSource {
  Future<List<DesignCategoryModel>> getCategories();
  Future<List<DesignModel>> getDesigns({
    String? categoryId,
    String? searchQuery,
  });
}

class DesignsRemoteDataSourceImpl implements DesignsDataSource {
  @override
  Future<List<DesignCategoryModel>> getCategories() async {
    // Mocking an API call
    await Future.delayed(const Duration(milliseconds: 600));
    return [
      const DesignCategoryModel(id: 'all', name: 'All'),
      const DesignCategoryModel(id: 'c1', name: 'Gaming'),
      const DesignCategoryModel(id: 'c2', name: 'Anime'),
      const DesignCategoryModel(id: 'c3', name: 'Quotes'),
      const DesignCategoryModel(id: 'c4', name: 'Minimalist'),
      const DesignCategoryModel(id: 'c5', name: 'Abstract'),
    ];
  }

  @override
  Future<List<DesignModel>> getDesigns({
    String? categoryId,
    String? searchQuery,
  }) async {
    // Mocking an API call
    await Future.delayed(const Duration(milliseconds: 600));

    final allDesigns = [
      const DesignModel(
        id: '1',
        title: 'Cyberpunk Samurai',
        imageUrl:
            'https://images.unsplash.com/photo-1542831371-29b0f74f9713?q=80&w=2670&auto=format&fit=crop',
        designer: 'Neon Studio',
        tags: ['Gaming', 'Cyberpunk'],
        categoryName: 'Gaming',
        price: 24.99,
        description:
            'A futuristic samurai design inspired by cyberpunk aesthetics. Perfect for gamers and tech enthusiasts.',
      ),
      const DesignModel(
        id: '2',
        title: 'Gojo Satoru Minimal',
        imageUrl:
            'https://images.unsplash.com/photo-1578632767115-351597cf2477?q=80&w=2487&auto=format&fit=crop',
        designer: 'Anime Art',
        tags: ['Anime'],
        categoryName: 'Anime',
        price: 19.99,
        description:
            'Minimalist illustration of Gojo Satoru. A must-have for anime fans who love clean art.',
      ),
      const DesignModel(
        id: '3',
        title: 'Hustle Hard',
        imageUrl:
            'https://images.unsplash.com/photo-1552550186-b4845014382c?w=900&auto=format&fit=crop&q=60',
        designer: 'Typos',
        tags: ['Quotes'],
        categoryName: 'Quotes',
        price: 14.99,
        description:
            'Motivational typography to keep you inspired throughout the day. Bold and impactful.',
      ),
      const DesignModel(
        id: '4',
        title: 'Abstract Waves',
        imageUrl:
            'https://images.unsplash.com/photo-1541701494587-cb58502866ab?q=80&w=2670&auto=format&fit=crop',
        designer: 'Modern Canvas',
        tags: ['Abstract'],
        categoryName: 'Abstract',
        price: 29.99,
        description:
            'Fluid abstract waves with a modern color palette. Adds a touch of sophistication to any product.',
      ),
      const DesignModel(
        id: '5',
        title: 'Pixel Knight',
        imageUrl:
            'https://images.unsplash.com/photo-1550745165-9bc0b252726f?q=80&w=2670&auto=format&fit=crop',
        designer: 'Retro Gaming',
        tags: ['Gaming'],
        categoryName: 'Gaming',
        price: 21.99,
        description:
            'Retro pixel art knight. Perfect for nostalgic gamers and lovers of 8-bit aesthetics.',
      ),
      const DesignModel(
        id: '6',
        title: 'Simple Geometry',
        imageUrl:
            'https://images.unsplash.com/photo-1557672172-298e090bd0f1?q=80&w=2574&auto=format&fit=crop',
        designer: 'Basic Shapes',
        tags: ['Minimalist'],
        categoryName: 'Minimalist',
        price: 17.99,
        description:
            'Clean geometric patterns for a minimalist look. Subtle yet stylish.',
      ),
    ];

    List<DesignModel> filtered = allDesigns;

    if (categoryId != null && categoryId != 'all') {
      final categoryName = (await getCategories())
          .firstWhere(
            (c) => c.id == categoryId,
            orElse: () => const DesignCategoryModel(id: 'unknown', name: ''),
          )
          .name;
      filtered = filtered
          .where((d) => d.tags?.contains(categoryName) ?? false)
          .toList();
    }

    if (searchQuery != null && searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (d) => d.title.toLowerCase().contains(searchQuery.toLowerCase()),
          )
          .toList();
    }

    return filtered;
  }
}
