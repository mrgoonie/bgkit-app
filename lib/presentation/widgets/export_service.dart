import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class ExportService {
  Future<bool> saveToGallery(Uint8List imageBytes) async {
    try {
      final result = await ImageGallerySaver.saveImage(
        imageBytes,
        quality: 100,
        name: 'BGKit_${DateTime.now().millisecondsSinceEpoch}',
      );

      return result['isSuccess'] == true;
    } catch (e) {
      debugPrint('Error saving image: $e');
      return false;
    }
  }

  Future<void> shareImage(Uint8List imageBytes, {Rect? sharePositionOrigin}) async {
    try {
      // Get temporary directory
      final directory = await getTemporaryDirectory();
      final fileName = 'BGKit_${DateTime.now().millisecondsSinceEpoch}.png';
      final imagePath = '${directory.path}/$fileName';

      // Write image to temporary file
      final imageFile = File(imagePath);
      await imageFile.writeAsBytes(imageBytes);

      // Share the file with proper position origin for iOS
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(imagePath)],
          text: 'Created with BGKit',
          sharePositionOrigin: sharePositionOrigin,
        ),
      );

      // Clean up temporary file after a delay
      Future.delayed(const Duration(seconds: 30), () {
        if (imageFile.existsSync()) {
          imageFile.deleteSync();
        }
      });
    } catch (e) {
      debugPrint('Error sharing image: $e');
      rethrow;
    }
  }

  Future<File?> saveToTemporaryFile(Uint8List imageBytes) async {
    try {
      final directory = await getTemporaryDirectory();
      final fileName = 'BGKit_${DateTime.now().millisecondsSinceEpoch}.png';
      final imagePath = '${directory.path}/$fileName';

      final imageFile = File(imagePath);
      await imageFile.writeAsBytes(imageBytes);

      return imageFile;
    } catch (e) {
      debugPrint('Error saving to temporary file: $e');
      return null;
    }
  }
}