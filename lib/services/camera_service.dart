import 'dart:io';
import 'package:image_picker/image_picker.dart';

class CameraService {
  final ImagePicker picker = ImagePicker();

  Future<File?> takePicture() async {
    final photo = await picker.pickImage(
      source: ImageSource.camera,
    );

    if (photo == null) {
      return null;
    }

    return File(photo.path);
  }
}