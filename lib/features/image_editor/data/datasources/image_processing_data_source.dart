import 'dart:io';
import 'dart:typed_data';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image/image.dart' as img;
import 'package:image_processing/features/image_editor/domain/entities/compression_options.dart';
import 'package:image_processing/features/image_editor/domain/entities/filter_type.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

/// Data source for image processing operations.
/// Handles filter application and compression using image processing libraries.
class ImageProcessingDataSource {
  /// Apply a filter to an image file
  /// Returns the path to the new filtered image file
  Future<String> applyFilter({
    required String imagePath,
    required FilterType filter,
    Map<String, dynamic>? parameters,
  }) async {
    // Read the image file
    final File imageFile = File(imagePath);
    final Uint8List imageBytes = await imageFile.readAsBytes();
    
    // Decode the image
    img.Image? image = img.decodeImage(imageBytes);
    if (image == null) {
      throw Exception('Failed to decode image');
    }

    // Apply the filter
    img.Image processedImage; 
    switch (filter) {
      case FilterType.grayscale:
        processedImage = _applyGrayscale(image);
        break;
      case FilterType.threshold:
        final threshold = parameters?['threshold'] as int? ?? 128;
        processedImage = _applyThreshold(image, threshold);
        break;
      case FilterType.sharpen:
        processedImage = _applySharpen(image);
        break;
    }

    // Save the processed image
    final String newPath = await _saveProcessedImage(
      processedImage,
      imagePath,
      filter.displayName.toLowerCase(),
    );

    return newPath;
  }

  /// Apply grayscale filter to an image
  img.Image _applyGrayscale(img.Image image) {
    return img.grayscale(image);
  }

  /// Apply threshold filter to an image
  /// Converts image to black and white based on threshold value
  img.Image _applyThreshold(img.Image image, int threshold) {
    // First convert to grayscale
    final grayscale = img.grayscale(image);
    
    // Apply threshold
    for (int y = 0; y < grayscale.height; y++) {
      for (int x = 0; x < grayscale.width; x++) {
        final pixel = grayscale.getPixel(x, y);
        final luminance = pixel.r.toInt();
        
        // Set to white or black based on threshold
        final newColor = luminance > threshold ? 255 : 0;
        grayscale.setPixelRgba(x, y, newColor, newColor, newColor, 255);
      }
    }
    
    return grayscale;
  }

  /// Apply sharpen filter to an image
  img.Image _applySharpen(img.Image image) {
    // Simple sharpen using convolution
    // Sharpen kernel:
    //  0 -1  0
    // -1  5 -1
    //  0 -1  0
    return img.convolution(
      image,
      filter: [
        0, -1, 0,
        -1, 5, -1,
        0, -1, 0,
      ],
      div: 1,
      offset: 0,
    );
  }

  /// Compress an image with the given options
  /// Returns the path to the compressed image file
  Future<String> compressImage({
    required String imagePath,
    required CompressionOptions options,
  }) async {
    final File imageFile = File(imagePath);
    
    // Generate output path
    final Directory tempDir = await getTemporaryDirectory();
    final String fileName = path.basenameWithoutExtension(imagePath);
    final String outputPath = path.join(
      tempDir.path,
      '${fileName}_compressed_${DateTime.now().millisecondsSinceEpoch}.jpg',
    );

    // Compress the image
    final XFile? compressedFile = await FlutterImageCompress.compressAndGetFile(
      imageFile.absolute.path,
      outputPath,
      quality: options.quality,
      minWidth: options.targetWidth ?? 0,
      minHeight: options.targetHeight ?? 0,
    );

    if (compressedFile == null) {
      throw Exception('Failed to compress image');
    }

    return compressedFile.path;
  }

  /// Save a processed image to a temporary file
  Future<String> _saveProcessedImage(
    img.Image image,
    String originalPath,
    String filterName,
  ) async {
    final Directory tempDir = await getTemporaryDirectory();
    final String fileName = path.basenameWithoutExtension(originalPath);
    final String outputPath = path.join(
      tempDir.path,
      '${fileName}_${filterName}_${DateTime.now().millisecondsSinceEpoch}.jpg',
    );

    // Encode and save
    final Uint8List encodedImage = Uint8List.fromList(img.encodeJpg(image));
    final File outputFile = File(outputPath);
    await outputFile.writeAsBytes(encodedImage);

    return outputPath;
  }

  /// Get image dimensions and size
  Future<Map<String, int>> getImageInfo(String imagePath) async {
    final File imageFile = File(imagePath);
    final Uint8List imageBytes = await imageFile.readAsBytes();
    final img.Image? image = img.decodeImage(imageBytes);

    if (image == null) {
      throw Exception('Failed to decode image');
    }

    final int fileSize = await imageFile.length();

    return {
      'width': image.width,
      'height': image.height,
      'sizeBytes': fileSize,
    };
  }
}

