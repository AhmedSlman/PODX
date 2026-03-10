import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:ui';
import 'package:podx_flutter/features/customizer/data/model/customizer_model.dart';

abstract class CustomizerState {}

class CustomizerInitial extends CustomizerState {}

class CustomizerLoading extends CustomizerState {}

class CustomizerLoaded extends CustomizerState {
  final String selectedProductId;
  final String selectedColorId;
  final String selectedSizeId;
  final List<CustomizerDesign> appliedDesigns;
  final ProductSide currentSide;
  final Rect printArea;
  final List<String> designCategories;
  final String selectedDesignCategory;
  final List<DesignItem> availableDesigns;

  CustomizerLoaded({
    required this.selectedProductId,
    required this.selectedColorId,
    required this.selectedSizeId,
    this.appliedDesigns = const [],
    this.currentSide = ProductSide.front,
    this.printArea = const Rect.fromLTWH(-100, -150, 200, 300),
    this.designCategories = const [
      'All',
      'Anime',
      'Minimalist',
      'Gaming',
      'Vintage',
    ],
    this.selectedDesignCategory = 'All',
    this.availableDesigns = const [],
  });

  List<DesignItem> get filteredDesigns {
    if (selectedDesignCategory == 'All') return availableDesigns;
    return availableDesigns
        .where((d) => d.category == selectedDesignCategory)
        .toList();
  }

  CustomizerLoaded copyWith({
    String? selectedProductId,
    String? selectedColorId,
    String? selectedSizeId,
    List<CustomizerDesign>? appliedDesigns,
    ProductSide? currentSide,
    Rect? printArea,
    List<String>? designCategories,
    String? selectedDesignCategory,
    List<DesignItem>? availableDesigns,
  }) {
    return CustomizerLoaded(
      selectedProductId: selectedProductId ?? this.selectedProductId,
      selectedColorId: selectedColorId ?? this.selectedColorId,
      selectedSizeId: selectedSizeId ?? this.selectedSizeId,
      appliedDesigns: appliedDesigns ?? this.appliedDesigns,
      currentSide: currentSide ?? this.currentSide,
      printArea: printArea ?? this.printArea,
      designCategories: designCategories ?? this.designCategories,
      selectedDesignCategory:
          selectedDesignCategory ?? this.selectedDesignCategory,
      availableDesigns: availableDesigns ?? this.availableDesigns,
    );
  }
}

class CustomizerError extends CustomizerState {
  final String message;
  CustomizerError(this.message);
}

class CustomizerCubit extends Cubit<CustomizerState> {
  CustomizerCubit() : super(CustomizerInitial());

  final List<DesignItem> _mockDesigns = [
    DesignItem(
      id: 'd1',
      imageUrl: 'https://picsum.photos/seed/d1/200',
      category: 'Anime',
    ),
    DesignItem(
      id: 'd2',
      imageUrl: 'https://picsum.photos/seed/d2/200',
      category: 'Minimalist',
    ),
    DesignItem(
      id: 'd3',
      imageUrl: 'https://picsum.photos/seed/d3/200',
      category: 'Gaming',
    ),
    DesignItem(
      id: 'd4',
      imageUrl: 'https://picsum.photos/seed/d4/200',
      category: 'Vintage',
    ),
    DesignItem(
      id: 'd5',
      imageUrl: 'https://picsum.photos/seed/d5/200',
      category: 'Anime',
    ),
    DesignItem(
      id: 'd6',
      imageUrl: 'https://picsum.photos/seed/d6/200',
      category: 'Minimalist',
    ),
  ];

  void initCustomizer(String? productId) {
    emit(CustomizerLoading());
    Future.delayed(const Duration(milliseconds: 500), () {
      emit(
        CustomizerLoaded(
          selectedProductId: productId ?? 'hoodie_01',
          selectedColorId: 'white',
          selectedSizeId: 'L',
          availableDesigns: _mockDesigns,
        ),
      );
    });
  }

  void changeDesignCategory(String category) {
    if (state is CustomizerLoaded) {
      final currentState = state as CustomizerLoaded;
      emit(currentState.copyWith(selectedDesignCategory: category));
    }
  }

  void addDesign(String designId, String imageUrl) {
    if (state is CustomizerLoaded) {
      final currentState = state as CustomizerLoaded;
      final newDesign = CustomizerDesign(
        id: '${designId}_${DateTime.now().millisecondsSinceEpoch}',
        imageUrl: imageUrl,
        side: currentState.currentSide,
      );
      emit(
        currentState.copyWith(
          appliedDesigns: [...currentState.appliedDesigns, newDesign],
        ),
      );
    }
  }

  void toggleSide() {
    if (state is CustomizerLoaded) {
      final currentState = state as CustomizerLoaded;
      final nextSide = currentState.currentSide == ProductSide.front
          ? ProductSide.back
          : ProductSide.front;
      emit(currentState.copyWith(currentSide: nextSide));
    }
  }

  void updateDesignTransform(
    String id, {
    Offset? position,
    double? scale,
    double? rotation,
  }) {
    if (state is CustomizerLoaded) {
      final currentState = state as CustomizerLoaded;
      final updatedDesigns = currentState.appliedDesigns.map((d) {
        if (d.id == id) {
          return d.copyWith(
            position: position,
            scale: scale,
            rotation: rotation,
          );
        }
        return d;
      }).toList();
      emit(currentState.copyWith(appliedDesigns: updatedDesigns));
    }
  }

  void changeColor(String colorId) {
    if (state is CustomizerLoaded) {
      final currentState = state as CustomizerLoaded;
      emit(currentState.copyWith(selectedColorId: colorId));
    }
  }

  void changeSize(String sizeId) {
    if (state is CustomizerLoaded) {
      final currentState = state as CustomizerLoaded;
      emit(currentState.copyWith(selectedSizeId: sizeId));
    }
  }

  void removeDesign(String id) {
    if (state is CustomizerLoaded) {
      final currentState = state as CustomizerLoaded;
      final updatedDesigns = currentState.appliedDesigns
          .where((d) => d.id != id)
          .toList();
      emit(currentState.copyWith(appliedDesigns: updatedDesigns));
    }
  }
}
