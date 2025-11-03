import 'dart:io';
import 'package:image_picker/image_picker.dart';

/// Data source for camera operations.
/// Handles capturing images from the device camera.
class CameraDataSource {
  final ImagePicker _picker;

  CameraDataSource({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  /// Capture an image from the camera
  /// Returns the File if successful, null if cancelled
  Future<File?> captureImage() async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: CameraDevice.rear,
      );

      if (photo == null) {
        return null;
      }

      return File(photo.path);
    } catch (e) {
      throw Exception('Failed to capture image: $e');
    }
  }

  /// Pick an image from the gallery
  /// Returns the File if successful, null if cancelled
  Future<File?> pickImage() async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.gallery,
      );

      if (photo == null) {
        return null;
      }

      return File(photo.path);
    } catch (e) {
      throw Exception('Failed to pick image: $e');
    }
  }
}

