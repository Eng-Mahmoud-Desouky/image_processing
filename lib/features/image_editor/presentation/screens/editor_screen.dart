import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_processing/features/image_editor/presentation/providers/providers.dart';

/// Main image editor screen with toolbar and image preview.
/// Provides UI for capturing images and applying filters.
final comparisonProvider = StateProvider<bool>((ref) => false);

class EditorScreen extends ConsumerWidget {
  const EditorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editorState = ref.watch(imageEditorProvider);
    final isPeeking = ref.watch(comparisonProvider);

    // Determine which image to show
    final imageToShow = isPeeking && editorState.originalImage != null
        ? editorState.originalImage
        : editorState.currentImage;

    // Listen for messages
    final editorNotifier = ref.read(imageEditorProvider.notifier);

    // Show snackbar for messages
    ref.listen(imageEditorProvider, (previous, next) {
      if (next.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.errorMessage!),
            backgroundColor: Colors.red,
          ),
        );
        editorNotifier.clearMessages();
      } else if (next.successMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.successMessage!),
            backgroundColor: Colors.green,
          ),
        );
        editorNotifier.clearMessages();
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Image Editor'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          // Undo Button
          IconButton(
            icon: const Icon(Icons.undo),
            onPressed: editorState.undoStack.isNotEmpty
                ? () => editorNotifier.undo()
                : null,
          ),
          // Redo Button
          IconButton(
            icon: const Icon(Icons.redo),
            onPressed: editorState.redoStack.isNotEmpty
                ? () => editorNotifier.redo()
                : null,
          ),
          // Compare Button
          Listener(
            onPointerDown: (_) {
              if (editorState.originalImage != null) {
                ref.read(comparisonProvider.notifier).state = true;
              }
            },
            onPointerUp: (_) {
              ref.read(comparisonProvider.notifier).state = false;
            },
            onPointerCancel: (_) {
              ref.read(comparisonProvider.notifier).state = false;
            },
            child: IconButton(
              icon: const Icon(Icons.compare),
              onPressed: () {
                // Optional: Show a tooltip or message if clicked without holding?
                // For now, doing nothing on click is fine, or we could toggle.
                // But "Press and Hold" is the standard comparison interaction.
              },
            ),
          ),
          // Save Button
          IconButton(
            icon: const Icon(Icons.save),
            onPressed:
                editorState.isProcessing || editorState.currentImage == null
                ? null
                : () => editorNotifier.saveImage(),
          ),
          // Info Button
          if (editorState.currentImage != null)
            IconButton(
              icon: const Icon(Icons.info_outline),
              onPressed: () => _showImageInfo(context, editorState),
            ),
        ],
      ),
      body: Column(
        children: [
          // Image Preview Area
          Expanded(child: _buildImagePreview(editorState, imageToShow)),

          // Toolbar
          if (editorState.currentImage != null)
            _buildToolbar(context, editorNotifier, editorState.isProcessing),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: editorState.isProcessing
            ? null
            : () => editorNotifier.captureImage(),
        tooltip: 'Capture Image',
        child: const Icon(Icons.camera_alt),
      ),
    );
  }

  /// Build the image preview widget
  Widget _buildImagePreview(editorState, imageToShow) {
    if (editorState.isProcessing) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Processing...'),
          ],
        ),
      );
    }

    if (imageToShow == null) {
      // Use imageToShow here
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_photo_alternate, size: 100, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'Tap the camera button to capture an image',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return Container(
      color: Colors.grey[200],
      child: Center(
        child: InteractiveViewer(
          minScale: 0.5,
          maxScale: 4.0,
          child: Image.file(
            File(editorState.currentImage!.path),
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }

  /// Build the toolbar with filter buttons
  Widget _buildToolbar(
    BuildContext context,
    editorNotifier,
    bool isProcessing,
  ) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _buildToolbarButton(
              icon: Icons.filter_b_and_w,
              label: 'Grayscale',
              onPressed: isProcessing
                  ? null
                  : () => editorNotifier.applyGrayscale(),
            ),
            const SizedBox(width: 8),
            _buildToolbarButton(
              icon: Icons.contrast,
              label: 'Threshold',
              onPressed: isProcessing
                  ? null
                  : () => editorNotifier.applyThreshold(),
            ),
            const SizedBox(width: 8),
            _buildToolbarButton(
              icon: Icons.auto_fix_high,
              label: 'Sharpen',
              onPressed: isProcessing
                  ? null
                  : () => editorNotifier.applySharpen(),
            ),
            const SizedBox(width: 8),
            _buildToolbarButton(
              icon: Icons.compress,
              label: 'Compress',
              onPressed: isProcessing
                  ? null
                  : () => editorNotifier.compressImage(),
            ),
            // The save button was moved to the AppBar actions.
          ],
        ),
      ),
    );
  }

  /// Build a single toolbar button
  Widget _buildToolbarButton({
    required IconData icon,
    required String label,
    required VoidCallback? onPressed,
    Color? color,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(16),
          ),
          child: Icon(icon),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  /// Show image information dialog
  void _showImageInfo(BuildContext context, editorState) {
    final image = editorState.currentImage;
    if (image == null) return;

    final sizeInKB = (image.sizeBytes / 1024).toStringAsFixed(2);
    final sizeInMB = (image.sizeBytes / (1024 * 1024)).toStringAsFixed(2);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Image Information'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoRow('Dimensions', '${image.width} x ${image.height}'),
            _buildInfoRow('Size', '$sizeInKB KB ($sizeInMB MB)'),
            _buildInfoRow('Path', image.path),
            if (image.appliedFilters.isNotEmpty)
              _buildInfoRow('Applied Filters', image.appliedFilters.join(', ')),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  /// Build an information row for the dialog
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
