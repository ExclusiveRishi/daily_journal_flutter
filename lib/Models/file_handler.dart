import 'dart:async';
import 'dart:io';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';

class FileHandler {
  static Future<Directory> get localPath async {
    final docDirectory = await getApplicationDocumentsDirectory();
    final Directory directory;

    if (Platform.isWindows) {
      directory = Directory('${docDirectory.path}\\DailyJournal');
    } else {
      directory = Directory('${docDirectory.path}/DailyJournal');
    }

    if (!await directory.exists()) {
      await directory.create(recursive: true);
    }

    return directory;
  }

  Future<DirectoryNode> getDirectoryTree() async {
    final dir = await localPath;
    return await _scanDirectoryRecursive(dir);
  }

  static Future<String> get getCurrentDirectory async {
    final dir = await localPath;
    final String pathSeparator = Platform.isWindows ? '\\' : '/';

    // Don't escape backslashes in the date format - just use the separator
    final date = DateFormat('yyyy${pathSeparator}MMMM${pathSeparator}dd').format(DateTime.now());
    final currentFile = File('${dir.path}$pathSeparator$date');

    if (!await currentFile.exists()) {
      await currentFile.create(recursive: true, exclusive: false);
    }

    return currentFile.path;
  }

  Future<DirectoryNode> _scanDirectoryRecursive(Directory dir) async {
    final node = DirectoryNode(name: (Platform.isWindows) ? dir.path.split('\\').last :dir.path.split('/').last, path: dir.path);

    try {
      final entities = await dir.list().toList();

      for (final entity in entities) {
        if (entity is Directory) {
          // Recursively scan subdirectories
          final subNode = await _scanDirectoryRecursive(entity);
          node.subdirectories[subNode.name] = subNode;
        } else if (entity is File) {
          // Add file information
          final stat = await entity.stat();
          node.files.add(
            FileInfo(
              name: (Platform.isWindows) ? entity.path.split('\\').last :  entity.path.split('/').last,
              path: entity.path,
            ),
          );
        }
      }
    } catch (e) {
      print('Error scanning ${dir.path}: $e');
    }

    return node;
  }
}

class FileInfo {
  final String name;
  final String path;

  FileInfo({required this.name, required this.path});
}

class DirectoryNode {
  final String name;
  final String path;
  final Map<String, DirectoryNode> subdirectories;
  final List<FileInfo> files;
  bool isExpanded;

  DirectoryNode({
    required this.name,
    required this.path,
    Map<String, DirectoryNode>? subdirectories,
    List<FileInfo>? files,
    this.isExpanded = false,
  }) : subdirectories = subdirectories ?? {},
       files = files ?? [];

  bool get hasChildren => subdirectories.isNotEmpty || files.isNotEmpty;
}
