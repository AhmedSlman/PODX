# Implementation Plan: Profile Feature Rules Alignment

**Branch**: `003-profile-rules-alignment` | **Date**: 2026-03-11 | **Spec**: [spec.md](spec.md)

## Summary

This plan outlines the refactoring needed to bring the Profile feature into 100% compliance with the project's engineering standards. Specifically, we will relocate all design and decoration code from Sections to Widgets, ensuring Sections act solely as bridges between business logic (Cubit) and pure UI components.

## Technical Context

**Language/Version**: Dart & Flutter
**Primary Dependencies**: flutter_bloc, get_it
**Storage**: N/A
**Testing**: Static analysis (Linter) & visual inspection
**Target Platform**: iOS & Android
**Project Type**: mobile-app
**Performance Goals**: N/A (Refactor only)
**Constraints**: **Mandatory** View-Section-Widget pattern; **Zero** design code in Sections.
**Scale/Scope**: Refactoring `ProfileHeaderSection` and `ProfileOptionsSection` in `lib/features/profile`.

## Constitution Check

- **View-Section-Widget**: MANDATORY. Sections must be pure logic/orchestration.
- **Egyptian Arabic Communication**: MANDATORY for documentation and user interaction.
- **Premium Design/Reuse**: MANDATORY use of `AppColors` and `AppTypography`.

## Project Structure

### Documentation (this feature)

```text
specs/003-profile-rules-alignment/
├── plan.md              # This file
├── research.md          # Refactor strategy
├── data-model.md        # UI Component Model
└── tasks.md             # Implementation tasks
```

### Source Code

```text
lib/
└── features/
    └── profile/
        ├── presentation/
        │   ├── sections/
        │   │   ├── profile_header_section.dart    # REFACTOR: Remove styling
        │   │   └── profile_options_section.dart    # REFACTOR: Remove styling
        │   └── widgets/
        │       ├── profile_avatar_widget.dart
        │       ├── profile_info_widget.dart        # NEW: Encapsulate user name/email styling
        │       ├── profile_options_container.dart  # NEW: Encapsulate options list decoration
        │       └── profile_option_tile_widget.dart
```

## Refactor Strategy: Maximum Strictness (Zero Layout)

1.  **Zero Layout Enforcement**:
    -   **Sections** must NOT contain `Column`, `Row`, `Padding`, or `SizedBox` for layout.
    -   Create **Main Structure Widgets** for each section to handle internal layout.
    -   Sections will act as pure **Data/Logic Bridges**.

2.  **Profile Feature Execution**:
    -   **NEW** `ProfileHeaderWidget`: Encapsulates `Avatar`, `Info`, and all layout (`Padding`, `Column`, `SizedBox`).
    -   **NEW** `ProfileOptionsListWidget`: Encapsulates the entire options list structure.
    -   Refactor `ProfileHeaderSection` and `ProfileOptionsSection` to be pure bridges.

3.  **Design Feature Execution**:
    -   Refactor `DesignDetailsSection` to remove `Column` and `SizedBox`.
    -   Create `DesignDetailsContentWidget` to handle the content layout.

4.  **Audit**:
    -   Verify all components in `lib/features/profile` and `lib/features/designs` follow the strict Zero Layout rule.
