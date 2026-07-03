import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'hive_service.dart';
import 'note.dart';
import 'note_dialog.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final titleController = TextEditingController();
  final descController = TextEditingController();

  void addNote(BuildContext context) {
    titleController.clear();
    descController.clear();

    showDialog(
      context: context,
      builder: (_) => NoteDialog(
        titleController: titleController,
        descController: descController,
        onSave: () async {
          await HiveService.addNote(
            Note(title: titleController.text, description: descController.text),
          );

          Navigator.pop(context);
        },
      ),
    );
  }

  void editNote(BuildContext context, int index, Note note) {
    titleController.text = note.title;
    descController.text = note.description;

    showDialog(
      context: context,
      builder: (_) => NoteDialog(
        titleController: titleController,
        descController: descController,
        onSave: () async {
          await HiveService.updateNote(
            index,
            Note(title: titleController.text, description: descController.text),
          );

          Navigator.pop(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hive Notes")),

      floatingActionButton: FloatingActionButton(
        onPressed: () => addNote(context),
        child: const Icon(Icons.add),
      ),

      body: ValueListenableBuilder(
        valueListenable: HiveService.getBox().listenable(),

        builder: (context, box, child) {
          if (box.isEmpty) {
            return const Center(child: Text("No Notes"));
          }

          return ListView.builder(
            itemCount: box.length,

            itemBuilder: (context, index) {
              Note note = box.getAt(index)!;

              return Card(
                margin: const EdgeInsets.all(10),

                child: ListTile(
                  title: Text(note.title),

                  subtitle: Text(note.description),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,

                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          editNote(context, index, note);
                        },
                      ),

                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () async {
                          await HiveService.deleteNote(index);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
