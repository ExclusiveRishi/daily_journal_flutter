import 'dart:io';

import 'package:flutter/material.dart';

import '../Models/file_reader.dart';

class ReadPage extends StatelessWidget {
  final String filePath;

  const ReadPage({super.key, required this.filePath});

  @override
  Widget build(BuildContext context) {
    var filePathSplitList = (Platform.isWindows)
        ? filePath.split("\\")
        : filePath.split("/");
    final String pageTitle =
        "${filePathSplitList[filePathSplitList.length - 1]} ${filePathSplitList[filePathSplitList.length - 2]} ${filePathSplitList[filePathSplitList.length - 3]}";

    return Scaffold(
      appBar: AppBar(title: Text(pageTitle)),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsetsGeometry.directional(start: 20, end: 20, top: 10, bottom: 10),
            child: ListenableBuilder(
              listenable: FileReaderNotifier.instance,
              builder: (context, child) {
                return Text(FileReader.instance.lastContents ?? "Loading...");
              },
            ),
          ),
        ],
      ),
    );
  }
}
