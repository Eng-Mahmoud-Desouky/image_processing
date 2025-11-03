import 'package:freezed_annotation/freezed_annotation.dart';

part 'image_entity.freezed.dart';

/// Entity representing an image in the domain layer.
/// Contains metadata about the image and applied filters.
@freezed
class ImageEntity with _$ImageEntity {
  const factory ImageEntity({
    /// Unique identifier for the image
    required String id,
    
    /// File path to the image
    required String path,
    
    /// Image width in pixels
    required int width,
    
    /// Image height in pixels
    required int height,
    
    /// File size in bytes
    required int sizeBytes,
    
    /// List of filters that have been applied to this image
    @Default([]) List<String> appliedFilters,
  }) = _ImageEntity;
}

