# UI Component Model: Strict Presentation

## New Structural Widgets (Zero Layout Managers)

### `ProfileHeaderWidget`
- **Purpose**: Pure layout manager for the profile header.
- **Attributes**:
  - `String name`: User's name.
  - `String email`: User's email.
- **Internal Components**: `ProfileAvatarWidget`, `ProfileInfoWidget`.
- **Styling**: Handles `Padding`, `Column`, and `SizedBox`.

### `ProfileOptionsListWidget`
- **Purpose**: Orchestrates the list of profile options.
- **Attributes**:
  - `VoidCallback onEditAccount`, `onMyOrders`, `onMyDesigns`, `onChangeLanguage`, `onLogout`.
- **Internal Components**: `ProfileOptionsContainerWidget`, `ProfileOptionTileWidget`.
- **Styling**: Handles the `Column` of tiles.

### `DesignDetailsContentWidget`
- **Purpose**: Pure layout manager for design details.
- **Attributes**:
  - `DesignModel design`.
  - `VoidCallback onCustomizePressed`.
- **Internal Components**: `DesignDetailsHeaderWidget`, `DesignInfoBodyWidget`, `DesignBottomActionWidget`.
- **Styling**: Handles `Column`, `crossAxisAlignment`, and `SizedBox`.

## Refactored Sections (Pure Bridges)

### `ProfileHeaderSection`
- **Changes**: Returns ONLY `ProfileHeaderWidget` (wrapped in `BlocBuilder`).
- **Logic**: Maps `ProfileState` to widget parameters.

### `ProfileOptionsSection`
- **Changes**: Returns ONLY `ProfileOptionsListWidget`.
- **Logic**: Pure callback bridge.

### `DesignDetailsSection`
- **Changes**: Returns ONLY `DesignDetailsContentWidget`.
- **Logic**: Pure model bridge.
