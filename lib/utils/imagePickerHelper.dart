import 'dart:io';
import 'package:flutter/foundation.dart'; // For debugPrint
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart'; // For PlatformException


class ImagePickerHelper {
  static final ImagePicker _picker = ImagePicker();

  /// Returns picked File (Gallery)
  static Future<File?> pickFromGallery() async {
    return _pickImage(ImageSource.gallery);
  }

  /// Returns picked File (Camera)
  static Future<File?> pickFromCamera() async {
    return _pickImage(ImageSource.camera);
  }

  /// Private generic method to handle errors
  static Future<File?> _pickImage(ImageSource source) async {
    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        imageQuality: 80, // 0-100 (100 is max quality)
      );

      if (file == null) return null;
      return File(file.path);
    } on PlatformException catch (e) {
      // Handles permission denied errors
      debugPrint("Failed to pick image: $e");
      return null;
    } catch (e) {
      debugPrint("Unknown error: $e");
      return null;
    }
  }
}
