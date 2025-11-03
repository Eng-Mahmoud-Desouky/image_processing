/// Enum representing available image filters
enum FilterType {
  grayscale,
  threshold,
  sharpen,
}

/// Extension to get display names for filters
extension FilterTypeExtension on FilterType {
  String get displayName {
    switch (this) {
      case FilterType.grayscale:
        return 'Grayscale';
      case FilterType.threshold:
        return 'Threshold';
      case FilterType.sharpen:
        return 'Sharpen';
    }
  }
}

