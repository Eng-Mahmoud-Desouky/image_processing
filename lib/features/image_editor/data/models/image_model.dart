import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_processing/features/image_editor/domain/entities/image_entity.dart';

part 'image_model.freezed.dart';
part 'image_model.g.dart';

/// Data model for ImageEntity with JSON serialization support.
/// This is used in the data layer for persistence and network operations.
@freezed
class ImageModel with _$ImageModel {
  const ImageModel._();
  
  const factory ImageModel({
    required String id,
    required String path,
    required int width,
    required int height,
    required int sizeBytes,
    @Default([]) List<String> appliedFilters,
  }) = _ImageModel;

  /// Create ImageModel from JSON
  factory ImageModel.fromJson(Map<String, dynamic> json) =>
      _$ImageModelFromJson(json);

  /// Convert ImageModel to domain entity
  ImageEntity toEntity() {
    return ImageEntity(
      id: id,
      path: path,
      width: width,
      height: height,
      sizeBytes: sizeBytes,
      appliedFilters: appliedFilters,
    );
  }

  /// Create ImageModel from domain entity
  factory ImageModel.fromEntity(ImageEntity entity) {
    return ImageModel(
      id: entity.id,
      path: entity.path,
      width: entity.width,
      height: entity.height,
      sizeBytes: entity.sizeBytes,
      appliedFilters: entity.appliedFilters,
    );
  }
}

