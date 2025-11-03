import 'package:image_processing/features/image_editor/domain/entities/image_entity.dart';
import 'package:image_processing/features/image_editor/domain/repositories/image_repository.dart';

/// Use case for getting detailed information about an image.
class GetImageInfoUseCase {
  final ImageRepository _repository;

  GetImageInfoUseCase(this._repository);

  /// Execute to get image information from [imagePath]
  /// Returns ImageEntity with metadata (dimensions, size, etc.)
  Future<ImageEntity> execute(String imagePath) async {
    return await _repository.getImageInfo(imagePath);
  }
}

