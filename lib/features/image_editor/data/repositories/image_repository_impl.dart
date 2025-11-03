import 'dart:io';
import 'package:image_processing/features/image_editor/data/datasources/camera_data_source.dart';
import 'package:image_processing/features/image_editor/data/datasources/image_processing_data_source.dart';
import 'package:image_processing/features/image_editor/data/models/image_model.dart';
import 'package:image_processing/features/image_editor/domain/entities/compression_options.dart';
import 'package:image_processing/features/image_editor/domain/entities/filter_type.dart';
import 'package:image_processing/features/image_editor/domain/entities/image_entity.dart';
import 'package:image_processing/features/image_editor/domain/repositories/image_repository.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

/// Implementation of ImageRepository.
/// Coordinates between camera and image processing data sources.
class ImageRepositoryImpl implements ImageRepository {
  final CameraDataSource _cameraDataSource;
  final ImageProcessingDataSource _processingDataSource;
  final Uuid _uuid;

  ImageRepositoryImpl({
    required CameraDataSource cameraDataSource,
    required ImageProcessingDataSource processingDataSource,
    Uuid? uuid,
  })  : _cameraDataSource = cameraDataSource,
        _processingDataSource = processingDataSource,
        _uuid = uuid ?? const Uuid();

  @override
  Future<ImageEntity?> captureImage() async {
    // Capture image from camera
    final File? imageFile = await _cameraDataSource.captureImage();
    
    if (imageFile == null) {
      return null; // User cancelled
    }

    // Get image info
    final info = await _processingDataSource.getImageInfo(imageFile.path);

    // Create and return entity
    final model = ImageModel(
      id: _uuid.v4(),
      path: imageFile.path,
      width: info['width']!,
      height: info['height']!,
      sizeBytes: info['sizeBytes']!,
      appliedFilters: [],
    );

    return model.toEntity();
  }

  @override
  Future<ImageEntity> loadImage(String path) async {
    final info = await _processingDataSource.getImageInfo(path);

    final model = ImageModel(
      id: _uuid.v4(),
      path: path,
      width: info['width']!,
      height: info['height']!,
      sizeBytes: info['sizeBytes']!,
      appliedFilters: [],
    );

    return model.toEntity();
  }

  @override
  Future<ImageEntity> applyFilter({
    required String imagePath,
    required FilterType filter,
    Map<String, dynamic>? parameters,
  }) async {
    // Apply the filter
    final String newPath = await _processingDataSource.applyFilter(
      imagePath: imagePath,
      filter: filter,
      parameters: parameters,
    );

    // Get info about the new image
    final info = await _processingDataSource.getImageInfo(newPath);

    // Load the original image to get its applied filters
    final originalEntity = await loadImage(imagePath);

    // Create new entity with updated filters list
    final model = ImageModel(
      id: _uuid.v4(),
      path: newPath,
      width: info['width']!,
      height: info['height']!,
      sizeBytes: info['sizeBytes']!,
      appliedFilters: [...originalEntity.appliedFilters, filter.displayName],
    );

    return model.toEntity();
  }

  @override
  Future<ImageEntity> compressImage({
    required String imagePath,
    required CompressionOptions options,
  }) async {
    // Compress the image
    final String newPath = await _processingDataSource.compressImage(
      imagePath: imagePath,
      options: options,
    );

    // Get info about the compressed image
    final info = await _processingDataSource.getImageInfo(newPath);

    final model = ImageModel(
      id: _uuid.v4(),
      path: newPath,
      width: info['width']!,
      height: info['height']!,
      sizeBytes: info['sizeBytes']!,
      appliedFilters: [],
    );

    return model.toEntity();
  }

  @override
  Future<String> saveImage(String imagePath) async {
    // Get the app's documents directory
    final Directory appDir = await getApplicationDocumentsDirectory();
    final String fileName = path.basename(imagePath);
    final String savePath = path.join(appDir.path, 'saved_images', fileName);

    // Create directory if it doesn't exist
    final Directory saveDir = Directory(path.dirname(savePath));
    if (!await saveDir.exists()) {
      await saveDir.create(recursive: true);
    }

    // Copy the file
    final File sourceFile = File(imagePath);
    await sourceFile.copy(savePath);

    return savePath;
  }

  @override
  Future<ImageEntity> getImageInfo(String imagePath) async {
    final info = await _processingDataSource.getImageInfo(imagePath);

    final model = ImageModel(
      id: _uuid.v4(),
      path: imagePath,
      width: info['width']!,
      height: info['height']!,
      sizeBytes: info['sizeBytes']!,
      appliedFilters: [],
    );

    return model.toEntity();
  }
}

