import 'package:daily_journal/Models/file_reader.dart';
import 'package:daily_journal/Models/file_writer.dart';
import 'package:flutter/material.dart';

class CustomTextBox extends StatefulWidget {
  const CustomTextBox({super.key});

  @override
  State<StatefulWidget> createState() => _TextBox();
}

class _TextBox extends State<CustomTextBox> {
  @override
  Widget build(BuildContext context) {

    final _controller = TextEditingController(
      text: FileReader.instance.lastContents,
    );

    return Column(
      children: [
        Expanded(
          child: Container(
            color: Theme.of(context).colorScheme.secondaryContainer,
            padding: EdgeInsets.all(20),
            child: ListenableBuilder(
              listenable: FileReaderNotifier.instance,
              builder: (context, child) {
                return Focus(
                  child: TextField(
                    controller: _controller,
                    expands: true,
                    maxLines: null,
                    minLines: null,
                    autofocus: true,
                    autocorrect: true,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Start journaling your thoughts...",
                    ),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSecondaryContainer,
                    ),
                  ),
                  onFocusChange: (hasFocus) {
                    if (!hasFocus) {
                      FileWriter.instance.writeFile(_controller.text);
                    }
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
