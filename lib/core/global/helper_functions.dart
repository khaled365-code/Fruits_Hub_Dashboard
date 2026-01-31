



import 'package:image_picker/image_picker.dart';


Future<XFile?> imagePick({required ImageSource source})
{
  return ImagePicker().pickImage(source: source);
}