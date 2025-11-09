import 'package:daily_journal/Models/file_handler.dart';
import 'package:daily_journal/Models/file_reader.dart';
import 'package:daily_journal/views/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:daily_journal/views/textbox.dart';
import 'package:intl/intl.dart';

class App extends StatefulWidget
{
  const App({super.key});

  @override
  State<StatefulWidget> createState() => _AppState();

}

class _AppState extends State<App> {

  String selectedDate = DateFormat("dd MMMM yyyy").format(DateTime.now());

  @override
  Widget build(BuildContext context) {
    FileHandler.getCurrentDirectory.then((_filepath) => FileReader.instance.readFile(_filepath));
    return MaterialApp(
      title: 'Daily Journal',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      home: Scaffold(
        appBar: AppBar(
          title: Text(selectedDate),
          primary: true,
        ),
        drawer: AppDrawer(),
        body: SafeArea(child: CustomTextBox()),
      ),
    );
  }
}

