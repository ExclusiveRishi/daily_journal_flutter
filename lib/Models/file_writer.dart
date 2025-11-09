import 'dart:io';

import 'file_handler.dart';


class FileWriter {
  static FileWriter? _instance;

  FileWriter._();

  static FileWriter get instance => _instance ??= FileWriter._();

  bool get busy => _busy;
  bool _busy = false;

  void writeFile(String content) async {
    if (_busy) {
      return;
    }
    _busy = true;
    try {
      final _filePath = await FileHandler.getCurrentDirectory;
      var file = await File(_filePath).writeAsString(content);
    } finally {
      _busy = false;
    }
  }
}