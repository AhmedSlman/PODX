# Quickstart: Designs Feature Refactor

This guide details how to work with the refactored Designs UI components.

## UI Implementation Guidelines

When building or modifying the Designs feature UI:

1. **Widgets (`presentation/widgets/`)**:
    - Must extend `StatelessWidget`.
    - Must receive all data (text, URLs, callbacks) via the constructor.
    - **Never** inject `BuildContext` state (no `context.read` or `BlocBuilder`).
    - Use `AppColors` and `AppTypography` exclusively for styling.

2. **Sections (`presentation/sections/`)**:
    - Must extend `StatelessWidget`.
    - Allowed to use `BlocBuilder` and `BlocConsumer`.
    - Responsible for extracting state from `DesignsCubit` and passing it to target widgets.
    - Contains **zero** design/layout code (padding, margins, colors), except for basic structural orchestrators like `Column` or `ListView` if absolutely necessary to group widgets.

3. **Views (`presentation/views/`)**:
    - Build the `Scaffold` and integrate sections.
    - Setup `BlocProvider` if scope is local to the view.

## Example Usage

```dart
// Good Widget
class CategoryChipWidget extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  
  // ... constructor
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: isSelected ? AppColors.primary : AppColors.surface,
        child: Text(title, style: AppText.s14),
      ),
    );
  }
}

// Good Section
class DesignsCategoriesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DesignsCubit, DesignsState>(
      builder: (context, state) {
        return ListView.builder(
          itemCount: state.categories.length,
          itemBuilder: (context, index) {
            final category = state.categories[index];
            return CategoryChipWidget(
              title: category.name,
              isSelected: state.selectedCategoryId == category.id,
              onTap: () => context.read<DesignsCubit>().selectCategory(category.id),
            );
          }
        );
      }
    );
  }
}
```
