import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_processing/features/image_editor/domain/entities/image_entity.dart';

part 'image_editor_state.freezed.dart';

/// State for the image editor screen
@freezed
class ImageEditorState with _$ImageEditorState {
  const factory ImageEditorState({
    /// Current image being edited
    ImageEntity? currentImage,
    
    /// Whether an operation is in progress
    @Default(false) bool isProcessing,
    
    /// Error message if any
    String? errorMessage,
    
    /// Success message if any
    String? successMessage,
  }) = _ImageEditorState;
}

