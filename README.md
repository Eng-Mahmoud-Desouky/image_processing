# Image Processing App

A Flutter mobile application for image processing with Clean Architecture and feature-based structure. This app allows users to capture images, apply various filters (Grayscale, Threshold, Sharpen), compress images, and save them.

## Architecture

This project follows **Clean Architecture** principles with a feature-based structure:

```
lib/
└── features/
    └── image_editor/
        ├── data/
        │   ├── datasources/
        │   │   ├── camera_data_source.dart
        │   │   └── image_processing_data_source.dart
        │   ├── models/
        │   │   └── image_model.dart
        │   └── repositories/
        │       └── image_repository_impl.dart
        ├── domain/
        │   ├── entities/
        │   │   ├── compression_options.dart
        │   │   ├── filter_type.dart
        │   │   └── image_entity.dart
        │   ├── repositories/
        │   │   └── image_repository.dart
        │   └── usecases/
        │       ├── apply_grayscale.dart
        │       ├── apply_sharpen.dart
        │       ├── apply_threshold.dart
        │       ├── compress_image.dart
        │       └── get_image_info.dart
        └── presentation/
            ├── providers/
            │   └── providers.dart
            ├── screens/
            │   └── editor_screen.dart
            └── state/
                ├── image_editor_notifier.dart
                └── image_editor_state.dart
```

### Layers

- **Domain Layer**: Contains business logic, entities, repository interfaces, and use cases
- **Data Layer**: Implements repositories, data sources, and models with JSON serialization
- **Presentation Layer**: UI components, state management with Riverpod, and providers

## Features

- 📷 **Capture Images**: Take photos using device camera
- 🎨 **Image Filters**:
  - Grayscale: Convert images to black and white
  - Threshold: Binary black/white conversion
  - Sharpen: Enhance image details
- 🗜️ **Image Compression**: Reduce file size with quality control
- 💾 **Save Images**: Store processed images to device
- 📊 **Image Info**: View dimensions, file size, and applied filters

## Tech Stack

- **Flutter SDK**: ^3.9.2
- **State Management**: Riverpod v2
- **Code Generation**: Freezed, JSON Serializable
- **Image Processing**:
  - `image` package for filters
  - `flutter_image_compress` for compression
  - `image_picker` for camera access
- **Testing**: Mockito for unit tests

## Getting Started

### Prerequisites

- Flutter SDK 3.9.2 or higher
- Dart SDK
- Android Studio / Xcode (for mobile development)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd image_processing
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code with build_runner**

   This project uses Freezed for immutable models and code generation. Run:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

   For continuous code generation during development:
   ```bash
   flutter pub run build_runner watch --delete-conflicting-outputs
   ```

4. **Generate mock files for tests**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```


### Platform-Specific Setup

#### Android

Add the following permissions to `android/app/src/main/AndroidManifest.xml`:

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <!-- Add these permissions before <application> tag -->
    <uses-permission android:name="android.permission.CAMERA" />
    <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"
                     android:maxSdkVersion="32" />
    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"
                     android:maxSdkVersion="32" />
    <uses-permission android:name="android.permission.READ_MEDIA_IMAGES" />

    <application
        ...
    </application>
</manifest>
```

**Minimum SDK Version**: Ensure `minSdkVersion` is at least 21 in `android/app/build.gradle`:

```gradle
android {
    defaultConfig {
        minSdkVersion 21  // or higher
        ...
    }
}
```

#### iOS

Add the following keys to `ios/Runner/Info.plist`:

```xml
<dict>
    <!-- Add these keys -->
    <key>NSCameraUsageDescription</key>
    <string>This app needs camera access to capture images for processing</string>

    <key>NSPhotoLibraryUsageDescription</key>
    <string>This app needs photo library access to save processed images</string>

    <key>NSPhotoLibraryAddUsageDescription</key>
    <string>This app needs permission to save processed images to your photo library</string>

    ...
</dict>
```

**Minimum iOS Version**: Ensure platform version is at least 12.0 in `ios/Podfile`:

```ruby
platform :ios, '12.0'
```

### Running the App

```bash
# Run on connected device/emulator
flutter run

# Run in release mode
flutter run --release

# Run on specific device
flutter devices
flutter run -d <device-id>
```

## Running Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/features/image_editor/domain/usecases/apply_grayscale_test.dart

# Run tests with coverage
flutter test --coverage
```

## Usage

1. **Capture Image**: Tap the camera button (floating action button) to open the camera
2. **Apply Filters**: Once an image is captured, use the toolbar buttons to apply filters:
   - **Grayscale**: Convert to black and white
   - **Threshold**: Binary conversion
   - **Sharpen**: Enhance details
   - **Compress**: Reduce file size
   - **Save**: Save to device storage
3. **View Info**: Tap the info icon in the app bar to see image details

## Project Structure Details

### State Management

The app uses **Riverpod v2** for state management:

- `imageRepositoryProvider`: Provides the ImageRepository implementation
- `imageEditorProvider`: StateNotifierProvider managing the editor state
- `cameraDataSourceProvider`: Provides camera data source
- `imageProcessingDataSourceProvider`: Provides image processing data source

### Code Generation

The project uses several code generators:

- **Freezed**: For immutable data classes (entities, models, states)
- **JSON Serializable**: For JSON serialization of models
- **Mockito**: For generating mock classes in tests

Always run `build_runner` after modifying files with:
- `@freezed` annotations
- `@JsonSerializable` annotations
- `@GenerateMocks` annotations

## Development Workflow

1. Make changes to domain/data/presentation layers
2. If you modified freezed classes, run:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```
3. Run tests to ensure nothing broke:
   ```bash
   flutter test
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## Troubleshooting

### Build Runner Issues

If you encounter issues with generated files:
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Permission Issues

- **Android**: Make sure all permissions are added to AndroidManifest.xml
- **iOS**: Ensure Info.plist has all required usage descriptions
- **Runtime**: The app requests permissions at runtime using `permission_handler`

### Image Processing Issues

- Ensure images are not too large (may cause memory issues)
- Processing is done asynchronously to avoid blocking the UI
- Temporary files are stored in the app's temporary directory

## Contributing

1. Follow Clean Architecture principles
2. Keep business logic in the domain layer
3. Use Riverpod for state management
4. Write tests for use cases and critical functionality
5. Run code generation after modifying freezed classes
6. Format code before committing: `flutter format .`

## License

This project is licensed under the MIT License.

## Additional Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Riverpod Documentation](https://riverpod.dev/)
- [Freezed Package](https://pub.dev/packages/freezed)
- [Clean Architecture Guide](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
