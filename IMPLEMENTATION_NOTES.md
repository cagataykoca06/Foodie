# Implementation Notes - Foodie App

This document provides detailed technical information about the Foodie app implementation.

## Architecture Overview

### MVVM Pattern

The app follows the **Model-View-ViewModel** pattern:

- **Models**: Domain models in `Domain/Models/`
- **Views**: SwiftUI views in `Features/*/Views/`
- **ViewModels**: Observable objects in `Features/*/ViewModels/`

### Dependency Injection

All dependencies are managed through `DependencyContainer`:

```swift
class DependencyContainer {
    static let shared = DependencyContainer()
    
    lazy var recipeRepository: RecipeRepository
    lazy var cultureRepository: CultureRepository
    lazy var savedRecipeRepository: SavedRecipeRepository
    lazy var fridgeRepository: FridgeRepository
}
```

ViewModels receive dependencies through initializer injection, allowing for easy testing and mocking.

## Data Layer

### CoreData Stack

The app uses CoreData for local persistence:

- **PersistenceController**: Singleton managing the CoreData stack
- **Entities**: 
  - `FridgeItem`: Stores user's fridge ingredients
  - `SavedRecipe`: Stores bookmarked recipes

### Repositories

Repository pattern abstracts data access:

- **RecipeRepository**: Manages recipe data (currently from sample data)
- **CultureRepository**: Manages culture/cuisine data
- **FridgeRepository**: CRUD operations for fridge items
- **SavedRecipeRepository**: CRUD operations for saved recipes

### Sample Data

`SampleDataLoader` provides hardcoded sample data for:
- 6 cultures (Turkish, Italian, Japanese, Mexican, Indian, French)
- Multiple recipes per culture with full details

## Domain Models

### Recipe
```swift
struct Recipe: Identifiable, Codable, Hashable {
    let id: String
    let cultureId: String
    let title: String
    let imageName: String
    let description: String
    let requiredIngredients: [String]
    let steps: [RecipeStep]
    let totalTimeMinutes: Int
    var difficulty: String // Computed property
}
```

### RecipeStep
```swift
struct RecipeStep: Identifiable, Codable, Hashable {
    let id: String
    let order: Int
    let text: String
    let durationSeconds: Int?
    let isStoveStep: Bool
}
```

### Culture
```swift
struct Culture: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let imageName: String
}
```

## Feature Modules

### Explore Feature

- **View**: `ExploreView` - Grid display of culture cards
- **ViewModel**: `ExploreViewModel` - Loads and manages cultures
- **Navigation**: Taps navigate to `CultureRecipesView`

### Culture Recipes Feature

- **View**: `CultureRecipesView` - Lists recipes for a selected culture
- **ViewModel**: `CultureRecipesViewModel` - Filters recipes by culture
- **Navigation**: Taps navigate to `RecipeDetailView`

### Recipe Detail Feature

- **View**: `RecipeDetailView` - Shows full recipe information
- **ViewModel**: `RecipeDetailViewModel` - Manages recipe state and saving
- **Actions**: 
  - Save/Unsave recipe
  - Start cooking mode

### Cooking Mode Feature

- **View**: `CookingModeView` - Step-by-step cooking interface
- **ViewModel**: `CookingModeViewModel` - Manages step progression and timers
- **Features**:
  - Step-by-step navigation
  - Timer for steps with duration
  - Visual indicators for stove steps

### Fridge Feature

- **View**: `FridgeView` - Lists and manages fridge items
- **ViewModel**: `FridgeViewModel` - CRUD operations for fridge items
- **Persistence**: Uses CoreData via `FridgeRepository`

### Saved Recipes Feature

- **View**: `SavedRecipesView` - Lists saved recipes
- **ViewModel**: `SavedRecipesViewModel` - Loads saved recipes from CoreData
- **Persistence**: Uses CoreData via `SavedRecipeRepository`

### Profile Feature

- **View**: `ProfileView` - User profile screen
- **Status**: Basic implementation (can be extended)

## Navigation Flow

```
ContentView (TabView)
├── ExploreView
│   └── CultureRecipesView
│       └── RecipeDetailView
│           └── CookingModeView
├── FridgeView
├── SavedRecipesView
│   └── RecipeDetailView
│       └── CookingModeView
└── ProfileView
```

## CoreData Entities

### FridgeItem

```swift
@NSManaged public var id: UUID
@NSManaged public var name: String
@NSManaged public var quantity: String
```

### SavedRecipe

```swift
@NSManaged public var id: String
@NSManaged public var recipeData: Data // Encoded Recipe object
@NSManaged public var savedAt: Date
```

## State Management

- **@Published**: ViewModels use `@Published` properties for reactive updates
- **@State**: Local view state in SwiftUI views
- **@StateObject**: ViewModels owned by views
- **@ObservedObject**: ViewModels passed between views
- **@Environment**: CoreData context injected via environment

## Key Implementation Details

### Recipe Saving

Recipes are saved by encoding the `Recipe` struct to `Data` and storing in CoreData. When loading, recipes are decoded back to `Recipe` objects.

### Timer Management

Cooking mode uses `Timer` objects for steps with duration. Timers are properly invalidated when steps change or view disappears.

### Image Assets

Recipe and culture images are referenced by name. Ensure image assets are added to `Assets.xcassets`:
- Culture images: `turkish`, `italian`, `japanese`, `mexican`, `indian`, `french`
- Recipe images: `turkish-kebab`, `baklava`, `margherita-pizza`, etc.

## Testing Considerations

### Unit Testing

ViewModels can be tested by:
1. Injecting mock repositories
2. Testing state changes
3. Verifying repository method calls

### UI Testing

SwiftUI previews are available for most views. Use `#Preview` macros for rapid iteration.

## Future Enhancements

Potential improvements:
- Network layer for fetching recipes from API
- Image caching and loading
- Recipe search functionality
- Ingredient suggestions based on fridge contents
- Recipe sharing
- User authentication
- Cloud sync for saved recipes

## Performance Considerations

- **Lazy Loading**: Repositories use lazy initialization
- **CoreData**: Efficient queries with proper fetch requests
- **SwiftUI**: Views update reactively only when needed
- **Memory**: Timers are properly cleaned up

## Code Organization

- **Feature-based**: Code organized by feature, not by type
- **Separation of Concerns**: Clear boundaries between layers
- **Single Responsibility**: Each class/struct has one clear purpose
- **Dependency Injection**: Loose coupling through DI

## Build Configuration

### Debug Configuration
- Swift optimization: `-Onone`
- Debug symbols enabled
- Previews enabled

### Release Configuration
- Swift optimization: `-O`
- Debug symbols disabled
- Code signing configured

## Info.plist Configuration

The app uses auto-generated Info.plist with the following keys configured:

- `UIApplicationSceneManifest_Generation`: YES
- `UIApplicationSupportsIndirectInputEvents`: YES
- `UILaunchScreen_Generation`: YES
- `UISupportedInterfaceOrientations_iPhone`: Portrait, Landscape Left, Landscape Right
- `UISupportedInterfaceOrientations_iPad`: All orientations

## Deployment

- **Minimum iOS Version**: 15.6
- **Target Devices**: iPhone and iPad
- **Architecture**: arm64 (Apple Silicon and Intel)
- **Swift Version**: 5.0+

## Notes

- CoreData model name: `FoodieDataModel`
- Bundle identifier: `com.cagataydev.Foodie`
- App uses SwiftUI lifecycle (no UIKit AppDelegate/SceneDelegate)

