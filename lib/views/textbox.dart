import 'package:daily_journal/Models/file_reader.dart';
import 'package:daily_journal/Models/file_writer.dart';
import 'package:flutter/material.dart';

class CustomTextBox extends StatefulWidget {
  const CustomTextBox({super.key});

  @override
  State<StatefulWidget> createState() => _TextBox();
}

class _TextBox extends State<CustomTextBox> {
  late final TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(
      text: FileReader.instance.lastContents,
    );

    // If you need to update the controller when FileReader changes:
    FileReaderNotifier.instance.addListener(_onFileReaderChanged);
  }

  void _onFileReaderChanged() {
    // Only update if the text actually changed from external source
    if (controller.text != FileReader.instance.lastContents) {
      controller.text = FileReader.instance.lastContents!;
    }
  }

  @override
  void dispose() {
    FileReaderNotifier.instance.removeListener(_onFileReaderChanged);
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Container(
            color: Theme.of(context).colorScheme.secondaryContainer,
            padding: const EdgeInsets.all(20),
            child: Focus(
              child: TextField(
                controller: controller,
                expands: true,
                maxLines: null,
                minLines: null,
                autofocus: true,
                autocorrect: true,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: "Start journaling your thoughts...",
                ),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSecondaryContainer,
                ),
              ),
              onFocusChange: (hasFocus) {
                if (!hasFocus) {
                  FileWriter.instance.writeFile(controller.text);
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}
