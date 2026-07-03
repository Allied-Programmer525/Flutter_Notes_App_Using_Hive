import 'package:flutter/material.dart';

class NoteDialog extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController descController;
  final VoidCallback onSave;

  const NoteDialog({
    super.key,
    required this.titleController,
    required this.descController,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Note"),

      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: titleController,
            decoration: const InputDecoration(labelText: "Title"),
          ),

          const SizedBox(height: 10),

          TextField(
            controller: descController,
            decoration: const InputDecoration(labelText: "Description"),
          ),
        ],
      ),

      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),

        ElevatedButton(onPressed: onSave, child: const Text("Save")),
      ],
    );
  }
}
