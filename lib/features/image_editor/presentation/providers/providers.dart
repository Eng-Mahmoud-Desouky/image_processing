import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_processing/features/image_editor/data/datasources/camera_data_source.dart';
import 'package:image_processing/features/image_editor/data/datasources/image_processing_data_source.dart';
import 'package:image_processing/features/image_editor/data/repositories/image_repository_impl.dart';
import 'package:image_processing/features/image_editor/domain/repositories/image_repository.dart';
import 'package:image_processing/features/image_editor/presentation/state/image_editor_notifier.dart';
import 'package:image_processing/features/image_editor/presentation/state/image_editor_state.dart';

/// Provider for CameraDataSource
final cameraDataSourceProvider = Provider<CameraDataSource>((ref) {
  return CameraDataSource();
});

/// Provider for ImageProcessingDataSource
final imageProcessingDataSourceProvider = Provider<ImageProcessingDataSource>((ref) {
  return ImageProcessingDataSource();
});

/// Provider for ImageRepository
/// This is the main repository that the presentation layer uses
final imageRepositoryProvider = Provider<ImageRepository>((ref) {
  final cameraDataSource = ref.watch(cameraDataSourceProvider);
  final processingDataSource = ref.watch(imageProcessingDataSourceProvider);

  return ImageRepositoryImpl(
    cameraDataSource: cameraDataSource,
    processingDataSource: processingDataSource,
  );
});

/// StateNotifierProvider for managing the current image and editor state
final imageEditorProvider = StateNotifierProvider<ImageEditorNotifier, ImageEditorState>((ref) {
  final repository = ref.watch(imageRepositoryProvider);
  return ImageEditorNotifier(repository);
});

