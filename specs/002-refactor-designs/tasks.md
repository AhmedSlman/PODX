# Tasks: Designs Feature Refactor

**Input**: Design documents from `/specs/002-refactor-designs/`
**Prerequisites**: plan.md, spec.md, research.md, data-model.md, quickstart.md

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Preparing the refactor environment and base files.

- [x] T001 Open and review `lib/features/designs/presentation/views/designs_view.dart`
- [x] T002 Open and review `lib/features/designs/presentation/views/design_details_view.dart`

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core UI structure updates before breaking down specific elements.

- [x] T003 Ensure `AppColors` and `AppTypography` imports are available in the feature.
- [x] T004 Ensure `flutter_bloc` is used correctly with the View-Section-Widget pattern (no logic in widgets).

---

## Phase 3: User Story 1 - Consistent Premium Visual Experience (Priority: P1)

**Goal**: Refactor the designs library to strictly use the app's established design language (colors and typography) and eliminate all hardcoded styles.

### Implementation for User Story 1

- [x] T005 [US1] Extract & Refactor search bar into `DesignSearchBarWidget` in `lib/features/designs/presentation/widgets/design_search_bar_widget.dart`
- [x] T006 [US1] Extract & Refactor category chip into `CategoryChipWidget` in `lib/features/designs/presentation/widgets/category_chip_widget.dart`
- [x] T007 [US1] Extract & Refactor design card into `DesignLibraryCardWidget` in `lib/features/designs/presentation/widgets/design_library_card_widget.dart`
- [x] T008 [US1] Refactor `DesignsCategoriesSection` in `lib/features/designs/presentation/sections/designs_categories_section.dart` to use the pure `CategoryChipWidget`
- [x] T009 [US1] Refactor `DesignsGridSection` in `lib/features/designs/presentation/sections/designs_grid_section.dart` to use the pure `DesignLibraryCardWidget`
- [x] T010 [US1] Refactor `DesignsView` to only compose sections and provide Cubits, removing any leftover raw UI code.
- [x] T011 [US1] Audit and remove any remaining hardcoded colors or text styles in the aforementioned files, replacing them with `AppColors` and `AppText`.

---

## Phase 4: User Story 2 - Maintainable and Scalable Architecture (Priority: P1)

**Goal**: Refactor the design details view to ensure strict adherence to the Clean Architecture and View-Section-Widget patterns.

### Implementation for User Story 2

- [x] T012 [P] [US2] Extract immersive header into `DesignDetailsHeaderWidget` in `lib/features/designs/presentation/widgets/design_details_header_widget.dart` (ensure no business logic)
- [x] T013 [P] [US2] Extract designer bio/info into `DesignerInfoWidget` in `lib/features/designs/presentation/widgets/designer_info_widget.dart` (ensure no business logic)
- [x] T014 [US2] Create or update `DesignDetailsSection` in `lib/features/designs/presentation/sections/design_details_section.dart` to orchestrate state from `DesignsCubit` and pass data to the new widgets.
- [x] T015 [US2] Refactor `DesignDetailsView` in `lib/features/designs/presentation/views/design_details_view.dart` to be a pure orchestrator of sections, moving the "Customize" navigation logic into a BlabListener or passing it as a callback from the Section.

---

## Phase 5: Polish & Cross-Cutting Concerns

**Purpose**: Final verification and styling review.

- [x] T016 Run `dart format .` to format the refactored code.
- [x] T017 Run flutter analyze to ensure no architectural violations or unused imports.
- [x] T018 Verify that all extracted widgets (`presentation/widgets/`) are pure and contain NO `context.read` or `BlocProvider`.
