import 'package:daily_journal/Models/file_handler.dart';
import 'package:daily_journal/Models/file_reader.dart';
import 'package:daily_journal/views/read_page.dart';
import 'package:flutter/material.dart';

class AppDrawer extends StatefulWidget{
  const AppDrawer({super.key});

  @override
  State<StatefulWidget> createState() => _AppDrawer();
}

class _AppDrawer extends State<AppDrawer> {
  DirectoryNode? rootNode;
  bool isLoading = true;
  final fileHandler = FileHandler();

  @override
  void initState() {
    super.initState();
    loadDirectoryTree();
  }

  Future<void> loadDirectoryTree() async {
    rootNode = await fileHandler.getDirectoryTree();
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (isLoading) {
      return Center(child: CircularProgressIndicator());
    }

    return Drawer(
      // Add a ListView to the drawer. This ensures the user can scroll
      // through the options in the drawer if there isn't enough vertical
      // space to fit everything.
      child: ListView(
        // Important: Remove any padding from the ListView.
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: theme.colorScheme.primary),
            child: Text('Drawer Header', style: TextStyle(color: theme.colorScheme.onPrimary),),
          ),
          ...buildTreeView(rootNode!),
        ],
      ),
    );
  }

  List<Widget> buildTreeView(DirectoryNode node) {
    return [
      ...node.subdirectories.values.map((subdir) {
        return ExpansionTile(
          title: Text(subdir.name),
          children: buildTreeView(subdir),
        );
      }),
      ...node.files.map((file) {
        return ListTile(
          title: Text(file.name),
          onTap: () {
            FileReader.instance.readFile(file.path);
            Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ReadPage(filePath: file.path,))
            );
          },
        );
      }),
    ];
  }

}