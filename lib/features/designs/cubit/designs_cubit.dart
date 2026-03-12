import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/repo/designs_repository.dart';
import 'designs_state.dart';

class DesignsCubit extends Cubit<DesignsState> {
  final DesignsRepository repository;

  DesignsCubit({required this.repository}) : super(DesignsInitial());

  String _currentQuery = '';

  Future<void> fetchInitialData() async {
    emit(DesignsLoading());

    final categoriesResult = await repository.getCategories();

    categoriesResult.fold(
      onSuccess: (categories) async {
        final initialCategoryId = categories.isNotEmpty
            ? categories.first.id
            : 'all';

        final designsResult = await repository.getDesigns(
          categoryId: initialCategoryId,
          searchQuery: _currentQuery,
        );

        designsResult.fold(
          onSuccess: (designs) {
            emit(
              DesignsLoaded(
                categories: categories,
                designs: designs,
                selectedCategoryId: initialCategoryId,
              ),
            );
          },
          onFailure: (failure) {
            emit(DesignsError(failure.message));
          },
        );
      },
      onFailure: (failure) {
        emit(DesignsError(failure.message));
      },
    );
  }

  Future<void> selectCategory(String categoryId) async {
    if (state is DesignsLoaded) {
      final currentState = state as DesignsLoaded;

      // Don't refetch if selecting the same category
      if (currentState.selectedCategoryId == categoryId) return;

      emit(DesignsLoading()); // Or maybe keep current state and show refreshing

      final designsResult = await repository.getDesigns(
        categoryId: categoryId,
        searchQuery: _currentQuery,
      );

      designsResult.fold(
        onSuccess: (designs) {
          emit(
            currentState.copyWith(
              selectedCategoryId: categoryId,
              designs: designs,
            ),
          );
        },
        onFailure: (failure) {
          emit(DesignsError(failure.message));
        },
      );
    }
  }

  Future<void> searchDesigns(String query) async {
    if (state is DesignsLoaded) {
      final currentState = state as DesignsLoaded;
      _currentQuery = query;

      // Keep current categories and selected id, but fetch new designs based on search
      final designsResult = await repository.getDesigns(
        categoryId: currentState.selectedCategoryId,
        searchQuery: _currentQuery,
      );

      designsResult.fold(
        onSuccess: (designs) {
          emit(currentState.copyWith(designs: designs));
        },
        onFailure: (failure) {
          // If search fails, just show error
          emit(DesignsError(failure.message));
        },
      );
    }
  }
}
