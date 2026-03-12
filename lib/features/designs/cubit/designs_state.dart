import '../data/model/design_model.dart';
import '../data/model/design_category_model.dart';

abstract class DesignsState {
  const DesignsState();
}

class DesignsInitial extends DesignsState {}

class DesignsLoading extends DesignsState {}

class DesignsLoaded extends DesignsState {
  final List<DesignCategoryModel> categories;
  final List<DesignModel> designs;
  final String? selectedCategoryId;
  final String? searchQuery;

  const DesignsLoaded({
    required this.categories,
    required this.designs,
    this.selectedCategoryId,
    this.searchQuery,
  });

  DesignsLoaded copyWith({
    List<DesignCategoryModel>? categories,
    List<DesignModel>? designs,
    String? selectedCategoryId,
    String? searchQuery,
  }) {
    return DesignsLoaded(
      categories: categories ?? this.categories,
      designs: designs ?? this.designs,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class DesignsError extends DesignsState {
  final String message;

  const DesignsError(this.message);
}
