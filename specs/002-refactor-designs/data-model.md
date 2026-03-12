# Data Model: Designs Feature Refactor

The models already exist from the initial implementation, but they are documented here for context during the UI refactor to track what data the pure widgets will receive.

## Entities

### `DesignModel`
- `id` (String)
- `imageUrl` (String)
- `title` (String)
- `categoryName` (String)
- `description` (String)
- `price` (double)
- `designerName` (String)
- `designerAvatarUrl` (String?)

### `DesignCategoryModel`
- `id` (String)
- `name` (String)

## Relationships

- A `DesignModel` belongs to one or more `DesignCategoryModel`s. 
- The UI sections will map lists of `DesignModel` to grids of `DesignLibraryCard` widgets.
- The UI sections will map lists of `DesignCategoryModel` to horizontal lists of `CategoryChipWidget`s.
