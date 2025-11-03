import 'package:freezed_annotation/freezed_annotation.dart';

part 'compression_options.freezed.dart';

/// Options for image compression
@freezed
class CompressionOptions with _$CompressionOptions {
  const factory CompressionOptions({
    /// Quality of compression (0-100)
    @Default(85) int quality,
    
    /// Target width (null to keep original)
    int? targetWidth,
    
    /// Target height (null to keep original)
    int? targetHeight,
  }) = _CompressionOptions;
}

