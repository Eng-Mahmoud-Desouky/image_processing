import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_processing/features/image_editor/domain/entities/compression_options.dart';
import 'package:image_processing/features/image_editor/domain/entities/filter_type.dart';
import 'package:image_processing/features/image_editor/domain/entities/image_entity.dart';
import 'package:image_processing/features/image_editor/domain/repositories/image_repository.dart';
import 'package:image_processing/features/image_editor/presentation/state/image_editor_state.dart';

/// Notifier for managing image editor state
class ImageEditorNotifier extends StateNotifier<ImageEditorState> {
  final ImageRepository _repository;

  ImageEditorNotifier(this._repository) : super(const ImageEditorState());

  /// Capture an image from the camera
  Future<void> captureImage() async {
    state = state.copyWith(isProcessing: true, errorMessage: null);

    try {
      final image = await _repository.captureImage();

      if (image != null) {
        state = state.copyWith(
          currentImage: image,
          originalImage: image, // Set original image
          undoStack: [], // Clear history on new image
          redoStack: [],
          isProcessing: false,
          successMessage: 'Image captured successfully',
        );
      } else {
        state = state.copyWith(
          isProcessing: false,
          errorMessage: 'Image capture cancelled',
        );
      }
    } catch (e) {
      state = state.copyWith(
        isProcessing: false,
        errorMessage: 'Failed to capture image: $e',
      );
    }
  }

  /// Add current image to history before modification
  void _addToHistory() {
    if (state.currentImage != null) {
      final newUndoStack = List<ImageEntity>.from(state.undoStack)
        ..add(state.currentImage!);
      state = state.copyWith(
        undoStack: newUndoStack,
        redoStack: [], // Clear redo stack on new action
      );
    }
  }

  /// Undo the last action
  void undo() {
    if (state.undoStack.isEmpty) return;

    final previousImage = state.undoStack.last;
    final newUndoStack = List<ImageEntity>.from(state.undoStack)..removeLast();
    final newRedoStack = List<ImageEntity>.from(state.redoStack);

    if (state.currentImage != null) {
      newRedoStack.add(state.currentImage!);
    }

    state = state.copyWith(
      currentImage: previousImage,
      undoStack: newUndoStack,
      redoStack: newRedoStack,
      successMessage: 'Undo successful',
    );
  }

  /// Redo the last undone action
  void redo() {
    if (state.redoStack.isEmpty) return;

    final nextImage = state.redoStack.last;
    final newRedoStack = List<ImageEntity>.from(state.redoStack)..removeLast();
    final newUndoStack = List<ImageEntity>.from(state.undoStack);

    if (state.currentImage != null) {
      newUndoStack.add(state.currentImage!);
    }

    state = state.copyWith(
      currentImage: nextImage,
      undoStack: newUndoStack,
      redoStack: newRedoStack,
      successMessage: 'Redo successful',
    );
  }

  /// Apply grayscale filter to the current image
  Future<void> applyGrayscale() async {
    if (state.currentImage == null) return;

    _addToHistory(); // Add to history before applying
    state = state.copyWith(isProcessing: true, errorMessage: null);

    try {
      final filteredImage = await _repository.applyFilter(
        imagePath: state.currentImage!.path,
        filter: FilterType.grayscale,
      );

      state = state.copyWith(
        currentImage: filteredImage,
        isProcessing: false,
        successMessage: 'Grayscale filter applied',
      );
    } catch (e) {
      state = state.copyWith(
        isProcessing: false,
        errorMessage: 'Failed to apply grayscale: $e',
      );
    }
  }

  /// Apply threshold filter to the current image
  Future<void> applyThreshold({int threshold = 128}) async {
    if (state.currentImage == null) return;

    _addToHistory(); // Add to history before applying
    state = state.copyWith(isProcessing: true, errorMessage: null);

    try {
      final filteredImage = await _repository.applyFilter(
        imagePath: state.currentImage!.path,
        filter: FilterType.threshold,
        parameters: {'threshold': threshold},
      );

      state = state.copyWith(
        currentImage: filteredImage,
        isProcessing: false,
        successMessage: 'Threshold filter applied',
      );
    } catch (e) {
      state = state.copyWith(
        isProcessing: false,
        errorMessage: 'Failed to apply threshold: $e',
      );
    }
  }

  /// Apply sharpen filter to the current image
  Future<void> applySharpen() async {
    if (state.currentImage == null) return;

    _addToHistory(); // Add to history before applying
    state = state.copyWith(isProcessing: true, errorMessage: null);

    try {
      final filteredImage = await _repository.applyFilter(
        imagePath: state.currentImage!.path,
        filter: FilterType.sharpen,
      );

      state = state.copyWith(
        currentImage: filteredImage,
        isProcessing: false,
        successMessage: 'Sharpen filter applied',
      );
    } catch (e) {
      state = state.copyWith(
        isProcessing: false,
        errorMessage: 'Failed to apply sharpen: $e',
      );
    }
  }

  /// Compress the current image
  Future<void> compressImage({int quality = 85}) async {
    if (state.currentImage == null) return;

    _addToHistory(); // Add to history before applying
    state = state.copyWith(isProcessing: true, errorMessage: null);

    try {
      final compressedImage = await _repository.compressImage(
        imagePath: state.currentImage!.path,
        options: CompressionOptions(quality: quality),
      );

      final originalSize = state.currentImage!.sizeBytes;
      final newSize = compressedImage.sizeBytes;
      final reduction = ((originalSize - newSize) / originalSize * 100)
          .toStringAsFixed(1);

      state = state.copyWith(
        currentImage: compressedImage,
        isProcessing: false,
        successMessage: 'Image compressed by $reduction%',
      );
    } catch (e) {
      state = state.copyWith(
        isProcessing: false,
        errorMessage: 'Failed to compress image: $e',
      );
    }
  }

  /// Save the current image
  Future<void> saveImage() async {
    if (state.currentImage == null) return;

    state = state.copyWith(isProcessing: true, errorMessage: null);

    try {
      final savedPath = await _repository.saveImage(state.currentImage!.path);

      state = state.copyWith(
        isProcessing: false,
        successMessage: 'Image saved to $savedPath',
      );
    } catch (e) {
      state = state.copyWith(
        isProcessing: false,
        errorMessage: 'Failed to save image: $e',
      );
    }
  }

  /// Clear messages
  void clearMessages() {
    state = state.copyWith(errorMessage: null, successMessage: null);
  }
}
