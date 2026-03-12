---
description: "Task list for Profile Page implementation"
---

# Tasks: Profile Page

**Input**: Design documents from `/specs/001-profile-page/`
**Prerequisites**: plan.md, spec.md, research.md, data-model.md

## Phase 1: Setup & Foundational
**Purpose**: Prepare core models and data layer required for all user stories.

- [x] T001 [P] Create `UserModel` in `lib/features/profile_page/data/model/user_model.dart`
- [x] T002 Implement `ProfileRemoteDataSource` in `lib/features/profile_page/data/data_source/profile_remote_data_source.dart`
- [x] T003 Implement `ProfileRepository` in `lib/features/profile_page/data/repo/profile_repo.dart` using `ApiResult.fold`
- [x] T004 [P] Register Repository and Data Source in `lib/features/profile_page/di/profile_page_di.dart`
- [x] T005 [P] Implement `ProfileCubit` and `ProfileState` in `lib/features/profile_page/cubit/`

---

## Phase 2: User Story 1 - View Profile and Options (P1)
**Purpose**: Display the user profile picture, name, and the list of account options.

- [x] T006 [P] [US1] Create pure UI widget `ProfileAvatarWidget` in `lib/features/profile_page/presentation/widgets/profile_avatar_widget.dart`
- [x] T007 [P] [US1] Create pure UI widget `ProfileOptionTileWidget` in `lib/features/profile_page/presentation/widgets/profile_option_tile_widget.dart`
- [x] T008 [US1] Create `ProfileHeaderSection` in `lib/features/profile_page/presentation/sections/profile_header_section.dart` (connect to Cubit for User info)
- [x] T009 [US1] Create `ProfileOptionsSection` in `lib/features/profile_page/presentation/sections/profile_options_section.dart` (display list of options)
- [x] T010 [US1] Assemble `ProfileView` in `lib/features/profile_page/presentation/views/profile_view.dart` combining Header and Options sections
- [x] T011 [P] [US1] Register `ProfileView` route in `lib/features/profile_page/router/profile_router.dart` and update main `app_router.dart` Profile tab

---

## Phase 3: User Story 2 - Account Actions (P2)
**Purpose**: Enable navigation and triggering actions for the menu options (Logout, Change Language, etc.).

- [x] T012 [P] [US2] Add mock implementations or route navigations for options (Edit Account, My Orders, My Designs, Change Language) in `ProfileOptionsSection`
- [x] T013 [US2] Implement Logout logic directly in `ProfileCubit`
- [x] T014 [US2] Update `ProfileOptionsSection` to call Logout when "Logout" is tapped and show proper loading/success states
- [x] T015 [US2] Add listener in `ProfileView` or main app to navigate to Auth/Login screen on successful logout

---

## Phase 4: Polish & Cross-Cutting Concerns
**Purpose**: Final UI polish matching the premium design and resolving any related warnings.

- [x] T016 Apply `AppColors` and `AppTypography` specifically to ensure a premium UI in `ProfileView` and its sections/widgets
- [x] T017 Code cleanup, `dart format .`, and resolve any lint warnings locally.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup & Foundational (Phase 1)**: blocking prerequisite.
- **User Story 1 (Phase 2)**: Depends on Phase 1.
- **User Story 2 (Phase 3)**: Depends on Phase 2 (UI must exist to wire actions).

### Implementation Strategy

1. Complete Phase 1 (Data & Logic skeleton).
2. Complete Phase 2 (MVP - Static UI connected to Cubit state).
3. Validate User Story 1 independently.
4. Complete Phase 3 (Add actions & logic to UI).
5. Complete Polish Phase.
