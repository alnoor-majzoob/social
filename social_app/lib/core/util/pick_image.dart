import 'package:image_picker/image_picker.dart';

Future<String?> pickImage() async {
  try {
    final xFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (xFile != null) {
      return xFile.path;
    } else {
      return null;
    }
  } catch (e) {
    return null;
  }
}
