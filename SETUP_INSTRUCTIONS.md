# Setup Instructions

This document outlines the manual steps required to complete the setup of the Image Processing App.

## ✅ Completed Automatically

The following have been set up for you:

1. ✅ Project structure with Clean Architecture
2. ✅ All required dependencies in `pubspec.yaml`
3. ✅ Domain layer (entities, repositories, use cases)
4. ✅ Data layer (data sources, repository implementations, models)
5. ✅ Presentation layer (screens, state management, providers)
6. ✅ Android permissions in `AndroidManifest.xml`
7. ✅ iOS permissions in `Info.plist`
8. ✅ Unit test example
9. ✅ Comprehensive README

## 🔧 Required Manual Steps

### Step 1: Install Dependencies

Run the following command to install all required packages:

```bash
flutter pub get
```

### Step 2: Generate Code with build_runner

This project uses Freezed for immutable models. You MUST run code generation before the app will compile:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

This will generate the following files:
- `*.freezed.dart` files for all entities, models, and states
- `*.g.dart` files for JSON serialization
- `*.mocks.dart` files for unit tests

**Expected output**: You should see messages about generating files for:
- `image_entity.dart`
- `compression_options.dart`
- `image_model.dart`
- `image_editor_state.dart`
- And test mocks

### Step 3: Verify Android Configuration (Optional)

Check `android/app/build.gradle` and ensure:

```gradle
android {
    defaultConfig {
        minSdkVersion 21  // Should be at least 21
        targetSdkVersion flutter.targetSdkVersion
        ...
    }
}
```

### Step 4: Verify iOS Configuration (Optional)

Check `ios/Podfile` and ensure:

```ruby
platform :ios, '12.0'  # Should be at least 12.0
```

### Step 5: Run the App

```bash
# For Android
flutter run

# For iOS (on macOS only)
flutter run -d ios

# For a specific device
flutter devices
flutter run -d <device-id>
```

## 🧪 Testing the Setup

### Run Unit Tests

After generating code, run the tests:

```bash
flutter test
```

You should see the `apply_grayscale_test.dart` test pass.

### Test the App Functionality

1. **Launch the app** - You should see the Image Editor screen
2. **Tap the camera button** - Camera should open (requires physical device or emulator with camera)
3. **Capture an image** - Image should display in the preview area
4. **Apply filters** - Tap Grayscale, Threshold, or Sharpen buttons
5. **Compress image** - Tap Compress button
6. **Save image** - Tap Save button
7. **View info** - Tap the info icon in the app bar

## 🐛 Troubleshooting

### Issue: "Target of URI doesn't exist" errors

**Solution**: You haven't run `build_runner` yet. Run:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Issue: Camera not working on emulator

**Solution**: Use a physical device or ensure your emulator has camera support enabled.

### Issue: Permission denied errors

**Solution**: 
- Make sure you've run `flutter pub get`
- Check that permissions are in `AndroidManifest.xml` and `Info.plist`
- On Android 6.0+, permissions are requested at runtime

### Issue: Build errors after running build_runner

**Solution**: Try cleaning and rebuilding:
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run
```

## 📝 Development Tips

### Continuous Code Generation

During development, you can run build_runner in watch mode:

```bash
flutter pub run build_runner watch --delete-conflicting-outputs
```

This will automatically regenerate files when you make changes.

### Hot Reload

After the initial build, you can use hot reload for faster development:
- Press `r` in the terminal
- Or use your IDE's hot reload button

### Adding New Features

When adding new features:

1. Create domain entities/use cases first
2. Implement data layer (repositories, data sources)
3. Create presentation layer (screens, state)
4. Run `build_runner` if you added `@freezed` classes
5. Write tests
6. Update providers if needed

## 🎯 Next Steps

After completing the setup:

1. **Explore the code structure** - Familiarize yourself with the Clean Architecture layers
2. **Read the README.md** - Comprehensive documentation of the project
3. **Run the tests** - Understand how testing works
4. **Customize the UI** - Modify colors, layouts, etc. in `editor_screen.dart`
5. **Add more filters** - Extend the image processing capabilities
6. **Improve error handling** - Add more robust error handling and user feedback

## 📚 Key Files to Know

- `lib/main.dart` - App entry point with ProviderScope
- `lib/features/image_editor/presentation/screens/editor_screen.dart` - Main UI
- `lib/features/image_editor/presentation/providers/providers.dart` - Riverpod providers
- `lib/features/image_editor/domain/repositories/image_repository.dart` - Repository interface
- `lib/features/image_editor/data/repositories/image_repository_impl.dart` - Repository implementation

## ✨ Features Implemented

- ✅ Camera capture
- ✅ Grayscale filter
- ✅ Threshold filter
- ✅ Sharpen filter
- ✅ Image compression
- ✅ Save to device
- ✅ Image info display
- ✅ Clean Architecture
- ✅ Riverpod state management
- ✅ Freezed immutable models
- ✅ Unit tests

Enjoy building with Clean Architecture! 🚀

