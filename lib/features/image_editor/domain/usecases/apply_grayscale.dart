import 'package:image_processing/features/image_editor/domain/entities/filter_type.dart';
import 'package:image_processing/features/image_editor/domain/entities/image_entity.dart';
import 'package:image_processing/features/image_editor/domain/repositories/image_repository.dart';

/// Use case for applying grayscale filter to an image.
/// Follows single responsibility principle - one use case per operation.
class ApplyGrayscaleUseCase {
  final ImageRepository _repository;

  ApplyGrayscaleUseCase(this._repository);

  /// Execute the grayscale filter on the image at [imagePath]
  /// Returns a new ImageEntity with the grayscale filter applied
  Future<ImageEntity> execute(String imagePath) async {
    return await _repository.applyFilter(
      imagePath: imagePath,
      filter: FilterType.grayscale,
    );
  }
}

