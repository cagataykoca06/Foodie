# Foodie - Recipe Discovery App

A modern iOS app built with SwiftUI that helps you discover and cook recipes from different cultures around the world.

## Features

- **Explore Cultures**: Browse recipes from Turkish, Italian, Japanese, Mexican, Indian, and French cuisines
- **Recipe Details**: View detailed recipe information including ingredients, steps, and cooking time
- **Cooking Mode**: Step-by-step guided cooking experience with timer support
- **Fridge Management**: Track ingredients in your fridge
- **Saved Recipes**: Bookmark your favorite recipes for quick access
- **Profile**: Personalize your cooking experience

## Architecture

The app follows **MVVM (Model-View-ViewModel)** architecture with:

- **Domain Layer**: Core business models (Recipe, Culture, Ingredient, RecipeStep)
- **Data Layer**: Repositories and CoreData persistence
- **Presentation Layer**: SwiftUI Views and ViewModels
- **Dependency Injection**: Centralized dependency management

## Tech Stack

- **SwiftUI**: Modern declarative UI framework
- **CoreData**: Local data persistence
- **MVVM**: Clean architecture pattern
- **iOS 15.6+**: Minimum deployment target

## Project Structure

```
FoodieApp/
├── Core/
│   ├── DI/              # Dependency Injection
│   └── Extensions/      # Swift extensions
├── Data/
│   ├── Persistence/     # CoreData stack and entities
│   ├── Repositories/    # Data access layer
│   └── SampleData/      # Sample recipe data
├── Domain/
│   └── Models/          # Domain models
└── Features/
    ├── CookingMode/     # Step-by-step cooking
    ├── CultureRecipes/  # Recipes by culture
    ├── Explore/         # Main exploration screen
    ├── Fridge/          # Ingredient management
    ├── Profile/         # User profile
    ├── RecipeDetail/    # Recipe details view
    └── Saved/           # Saved recipes
```

## Getting Started

See [SETUP_GUIDE.md](SETUP_GUIDE.md) for detailed setup instructions.

## Requirements

- Xcode 15.0 or later
- iOS 15.6 or later
- Swift 5.0 or later

## License

This project is created for educational purposes.

