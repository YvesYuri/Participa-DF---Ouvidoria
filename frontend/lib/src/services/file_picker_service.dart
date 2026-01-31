import 'package:file_picker/file_picker.dart'
    show FilePickerResult, FilePicker, FileType;
import 'package:ouvidoria/src/models/file_model.dart' show FileModel;
import 'package:uuid/uuid.dart' show Uuid;

class FilePickerService {
  Future<List<FileModel>> pickAudioFiles() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.audio,
        withData: true,
      );

      List<FileModel> files = [];

      if (result != null) {
        for (var file in result.files) {
          if (file.bytes != null) {
            files.add(
              FileModel(id: Uuid().v4(), name: file.name, type: "audio", bytes: file.bytes!),
            );
          }
        }
      }

      return files;
    } catch (e) {
      throw Exception('Error picking files: $e');
    }
  }

  Future<List<FileModel>> pickImageFiles() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.image,
        withData: true,
      );

      List<FileModel> files = [];

      if (result != null) {
        for (var file in result.files) {
          if (file.bytes != null) {
            files.add(
              FileModel(id: Uuid().v4(), name: file.name, type: "image", bytes: file.bytes!),
            );
          }
        }
      }

      return files;
    } catch (e) {
      throw Exception('Error picking files: $e');
    }
  }

  Future<List<FileModel>> pickVideoFiles() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.video,
        withData: true,
      );

      List<FileModel> files = [];

      if (result != null) {
        for (var file in result.files) {
          if (file.bytes != null) {
            files.add(
              FileModel(id: Uuid().v4(), name: file.name, type: "video", bytes: file.bytes!),
            );
          }
        }
      }

      return files;
    } catch (e) {
      throw Exception('Error picking files: $e');
    }
  }
}
