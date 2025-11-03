import 'package:image_processing/features/image_editor/domain/entities/compression_options.dart';
import 'package:image_processing/features/image_editor/domain/entities/image_entity.dart';
import 'package:image_processing/features/image_editor/domain/repositories/image_repository.dart';

/// Use case for compressing an image.
class CompressImageUseCase {
  final ImageRepository _repository;

  CompressImageUseCase(this._repository);

  /// Execute image compression on the image at [imagePath]
  /// [options] specify quality and target dimensions
  /// Returns a new ImageEntity with the compressed image
  Future<ImageEntity> execute({
    required String imagePath,
    required CompressionOptions options,
  }) async {
    return await _repository.compressImage(
      imagePath: imagePath,
      options: options,
    );
  }
}

