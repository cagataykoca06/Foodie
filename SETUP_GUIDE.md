# Setup Guide - Foodie App

This guide will help you set up the Foodie app project in Xcode.

## Prerequisites

- macOS with Xcode 15.0 or later installed
- iOS 15.6+ deployment target support
- Apple Developer account (for device testing)

## Step 1: Open the Project

1. Open Xcode
2. Navigate to `File > Open` and select the `Foodie.xcodeproj` file
3. Wait for Xcode to index the project

## Step 2: Configure Info.plist Settings

The project uses auto-generated Info.plist. Configure the following settings in Xcode:

### Access Project Settings

1. Select the **Foodie** project in the Project Navigator
2. Select the **Foodie** target
3. Go to the **Info** tab

### Required Info.plist Keys

Add or verify the following keys in the Info tab:

#### Basic App Information

- **Bundle Display Name**: `Foodie` 
- **Bundle Name**: `$(PRODUCT_NAME)`
- **Bundle Identifier**: `com.cagataydev.Foodie` 

#### App Capabilities

The following keys should already be configured via build settings:

- **UIApplicationSceneManifest**: Enabled (for SwiftUI lifecycle)
- **UILaunchScreen**: Auto-generated
- **UISupportedInterfaceOrientations (iPhone)**: Portrait, Landscape Left, Landscape Right
- **UISupportedInterfaceOrientations (iPad)**: All orientations

#### Privacy Descriptions (if needed in future)

- **NSPhotoLibraryUsageDescription**: "We need access to your photos to save recipe images"

> **Note**: These privacy keys are optional for the current version.

## Step 3: Configure Build Settings

### Verify Build Settings

1. Select the **Foodie** target
2. Go to the **Build Settings** tab
3. Verify the following:

#### General Settings
- **Product Bundle Identifier**: `com.cagataydev.Foodie`
- **Version**: `1.0`
- **Build**: `1`
- **Deployment Target**: `iOS 15.6` 

#### Signing & Capabilities
- **Signing Certificate**: Automatic (recommended)

#### Swift Compiler Settings
- **Swift Language Version**: Swift 5
- **Swift Compilation Mode**: Incremental (Debug) / Whole Module (Release)

## Step 4: CoreData Model Verification

1. Navigate to `FoodieApp/Data/Persistence/FoodieDataModel.xcdatamodeld`
2. Verify the following entities exist:
   - **FridgeItem**: Stores fridge ingredients
   - **SavedRecipe**: Stores saved recipes

## Step 5: Build and Run

1. Select a simulator or connected device from the device menu
2. Press `Cmd + R` or click the **Run** button
3. The app should build and launch successfully

## Step 6: Verify App Functionality

After the app launches, verify:

- ✅ Tab navigation works (Explore, Fridge, Saved, Profile)
- ✅ Explore screen shows culture cards
- ✅ Recipe details can be viewed
- ✅ Cooking mode functions properly
- ✅ Fridge items can be added/removed
- ✅ Recipes can be saved/unsaved

## Troubleshooting

### Build Errors

**Issue**: "Cannot find 'PersistenceController' in scope"
- **Solution**: Ensure `CoreDataStack.swift` is included in the target membership

**Issue**: CoreData model not found
- **Solution**: Verify `FoodieDataModel.xcdatamodeld` is included in the target

### Runtime Errors

**Issue**: App crashes on launch
- **Solution**: Check CoreData model name matches `FoodieDataModel` in `CoreDataStack.swift`

**Issue**: Sample data not loading
- **Solution**: Verify `SampleDataLoader.swift` is properly initialized

### Info.plist Issues

**Issue**: Info.plist keys not recognized
- **Solution**: Ensure you're using the correct key names (case-sensitive)
- **Solution**: For auto-generated Info.plist, use `INFOPLIST_KEY_*` in build settings

## Additional Configuration

### App Icons and Launch Screen

1. Add app icons to `Assets.xcassets > AppIcon`
2. Customize launch screen in `Assets.xcassets > LaunchImage` (if using images)

### Testing

- Use Xcode's built-in simulator for testing
- For device testing, ensure your device is registered in your Apple Developer account
- Enable Developer Mode on iOS 16+ devices

## Next Steps

- Review [IMPLEMENTATION_NOTES.md](IMPLEMENTATION_NOTES.md) for technical details
- Customize the app with your own recipes and cultures
- Add additional features as needed

## Support

For issues or questions, refer to the implementation notes or check the code comments in the source files.

