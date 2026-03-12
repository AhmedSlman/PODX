# Phase 0: Outline & Research

## Decisions

**Decision**: Strict adherence to the `View-Section-Widget` pattern.
- **Rationale**: The user's global rules mandate this for the presentation layer. Sections handle logic/Cubit connections, Widgets are pure UI, and Views assemble Sections.

**Decision**: Use `flutter_bloc` (Cubit) for state management.
- **Rationale**: Mandated by project rules. Business logic resides only in Cubits.

**Decision**: Use centralized `GetIt` for Dependency Injection.
- **Rationale**: The core `locator` will register feature-specific DI modules.

**Decision**: The profile design will use the `Premium` Uber-like aesthetic.
- **Rationale**: Required in the specification, utilizing `AppColors` and `AppTypography`. 

**Decision**: Data flow employs `ApiResult` and `fold`.
- **Rationale**: Repository will use `ApiResult` format, managing success and failure via the `.fold()` method.

**Alternatives considered**:
- MVC/MVVM: Rejected in favor of the required View-Section-Widget + Cubit clean architecture.
- Inline styling: Rejected in favor of Theme-based `AppColors` and `AppTypography`.
