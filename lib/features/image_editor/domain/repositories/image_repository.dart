import 'package:image_processing/features/image_editor/domain/entities/compression_options.dart';
import 'package:image_processing/features/image_editor/domain/entities/filter_type.dart';
import 'package:image_processing/features/image_editor/domain/entities/image_entity.dart';

/// Repository interface for image operations.
/// This defines the contract that data layer must implement.
abstract class ImageRepository {
  /// Capture an image from the camera
  /// Returns ImageEntity if successful, null if cancelled
  Future<ImageEntity?> captureImage();
  
  /// Load an image from the given file path
  /// Returns ImageEntity with metadata
  Future<ImageEntity> loadImage(String path);
  
  /// Apply a filter to the image at the given path
  /// Returns a new ImageEntity with the filtered image
  Future<ImageEntity> applyFilter({
    required String imagePath,
    required FilterType filter,
    Map<String, dynamic>? parameters,
  });
  
  /// Compress an image with the given options
  /// Returns a new ImageEntity with the compressed image
  Future<ImageEntity> compressImage({
    required String imagePath,
    required CompressionOptions options,
  });
  
  /// Save the image to the device gallery
  /// Returns the path where the image was saved
  Future<String> saveImage(String imagePath);
  
  /// Get detailed information about an image
  Future<ImageEntity> getImageInfo(String path);
}

