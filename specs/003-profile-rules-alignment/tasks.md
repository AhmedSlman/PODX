# Tasks: Profile Feature Rules Alignment

**Input**: Design documents from `/specs/003-profile-rules-alignment/`
**Prerequisites**: plan.md, spec.md, research.md, data-model.md

## Phase 1: Setup

- [x] T001 Verify project structure for `features/profile` matches rules

## Phase 2: Foundational (Structural Widget Extraction)

**Purpose**: Move ALL layout and orchestration code into pure Widgets.

- [x] T002 [P] Create `ProfileHeaderWidget` in `lib/features/profile/presentation/widgets/profile_header_widget.dart`
- [x] T003 [P] Create `ProfileOptionsListWidget` in `lib/features/profile/presentation/widgets/profile_options_list_widget.dart`
- [x] T004 [P] Create `DesignDetailsContentWidget` in `lib/features/designs/presentation/widgets/design_details_content_widget.dart`

## Phase 3: User Story 1 - Zero Layout Enforcement (Priority: P1)

**Goal**: Sections must return ONLY the structural widget.

- [x] T005 [US1] Refactor `ProfileHeaderSection` to return `ProfileHeaderWidget`.
- [x] T006 [US1] Refactor `ProfileOptionsSection` to return `ProfileOptionsListWidget`.
- [x] T007 [US1] Refactor `DesignDetailsSection` to return `DesignDetailsContentWidget`.

## Phase 4: Polish & Consistency

- [x] T008 [P] Audit `lib/features/designs/presentation/sections/` for any other rules violations.
- [x] T009 [P] Fix `withValues` deprecation in any modified or audited files.
- [x] T010 [P] Run `dart format .` on all modified files.

## Dependencies & Execution Order

### Phase Dependencies

- **Foundational (Phase 2)**: Prerequisite for Phase 3.
- **User Story 1 (Phase 3)**: Depends on new widgets from Phase 2.
- **Polish (Phase 4)**: Final step.

### Implementation Strategy

- TDD approach not requested, but will perform visual verification after each refactor.
- Move design first, then update bridges.
