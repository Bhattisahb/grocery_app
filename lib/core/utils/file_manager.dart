import 'package:image_picker/image_picker.dart';

class FileManager {
  Future<void> showModelSheetForImage({
    required Future<void> Function(List<String?>? value) getImages,
  }) async {
    final picker = ImagePicker();
    final images = await picker.pickMultiImage();
    await getImages(images.map((image) => image.path).toList());
  }
}

