import 'package:image_processing/features/image_editor/domain/entities/filter_type.dart';
import 'package:image_processing/features/image_editor/domain/entities/image_entity.dart';
import 'package:image_processing/features/image_editor/domain/repositories/image_repository.dart';

/// Use case for applying sharpen filter to an image.
class ApplySharpenUseCase {
  final ImageRepository _repository;

  ApplySharpenUseCase(this._repository);

  /// Execute the sharpen filter on the image at [imagePath]
  /// Returns a new ImageEntity with the sharpen filter applied
  Future<ImageEntity> execute(String imagePath) async {
    return await _repository.applyFilter(
      imagePath: imagePath,
      filter: FilterType.sharpen,
    );
  }
}

