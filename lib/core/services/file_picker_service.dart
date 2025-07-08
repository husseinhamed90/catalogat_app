import 'package:file_picker/file_picker.dart';

class FilePickerService {
  static Future<String?> pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['xlsx', 'xls', 'csv']);
    if (result != null && result.files.isNotEmpty) {
      return result.files.first.path;
    }
    return null;
  }
}