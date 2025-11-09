import 'dart:io';

import 'package:flutter/material.dart';

class FileReader {
  static FileReader? _instance;
  FileReader._();
  static FileReader get instance => _instance ??= FileReader._();


  bool get busy => _busy;
  bool _busy = false;

  bool get ready => _ready;
  bool _ready = false;

  String? lastContents;
  String? lastPath;

  void readFile(String path) async {
    _ready = false;
    if (_busy) {
      lastContents = "Something went wrong please restart the app.";
    }
    _busy = true;
    try {
      final contents = await File(path).readAsString();
      _clearCached();
      lastContents = (contents.trim().isNotEmpty) ? contents : "Looks like someone forgot to write here!";
      lastPath = path;
      _ready = true;
      FileReaderNotifier.instance.fileIsReady();
    } finally {
      _busy = false;
    }
  }

  void _clearCached() {
    lastContents = null;
    lastPath = null;
  }
}

class BusyException implements Exception {
  final String message;
  BusyException([this.message = "FileReader is busy"]);
  @override
  String toString() => "BusyException: $message";
}

class FileReaderNotifier extends ChangeNotifier {

  static FileReaderNotifier? _instance;
  FileReaderNotifier._();
  static FileReaderNotifier get instance => _instance ??= FileReaderNotifier._();

  void fileIsReady()
  {
    notifyListeners();
  }
}