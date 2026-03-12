# Data Model: Profile Page

## Entities

### `UserModel`

Represents the authenticated user's profile details.

- **Fields**:
  - `id` (String): Unique identifier.
  - `name` (String): Full name of the user.
  - `email` (String): User's email address.
  - `profilePictureUrl` (String?): Optional URL to the user's avatar image.

### `ProfileMenuItem`

A helper data structure for rendering the profile options list.

- **Fields**:
  - `title` (String): Localized title of the option.
  - `icon` (IconData or String path): The icon to display.
  - `action` (VoidCallback or Enum): The action to perform when tapped or route to navigate to.
  - `isDestructive` (bool): Indicates if it's a destructive action (e.g., Logout).

## State Transitions

- **ProfileState**:
  - `ProfileInitial`: Default state.
  - `ProfileLoading`: When fetching user data.
  - `ProfileLoaded`: Contains the `UserModel`.
  - `ProfileError`: Contains a localized error message if fetching fails.
  - `LogoutSuccess`: Triggered when the user logs out successfully.
