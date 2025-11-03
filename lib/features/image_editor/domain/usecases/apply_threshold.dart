import 'package:image_processing/features/image_editor/domain/entities/filter_type.dart';
import 'package:image_processing/features/image_editor/domain/entities/image_entity.dart';
import 'package:image_processing/features/image_editor/domain/repositories/image_repository.dart';

/// Use case for applying threshold filter to an image.
class ApplyThresholdUseCase {
  final ImageRepository _repository;

  ApplyThresholdUseCase(this._repository);

  /// Execute the threshold filter on the image at [imagePath]
  /// [threshold] value between 0-255 (default: 128)
  /// Returns a new ImageEntity with the threshold filter applied
  Future<ImageEntity> execute(String imagePath, {int threshold = 128}) async {
    return await _repository.applyFilter(
      imagePath: imagePath,
      filter: FilterType.threshold,
      parameters: {'threshold': threshold},
    );
  }
}

