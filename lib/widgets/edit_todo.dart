import 'package:flutter/material.dart';

class EditTodoDialog extends StatefulWidget {
  final String initialText;
  final Function(String) onSave;

  const EditTodoDialog({
    super.key,
    required this.initialText,
    required this.onSave,
  });

  @override
  _EditTodoDialogState createState() => _EditTodoDialogState();
}

class _EditTodoDialogState extends State<EditTodoDialog> {
  late TextEditingController _controller;

  // Initializing the text
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText);
  }

  // Clearing Memory used by _Controller
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Edit Todo', style: TextStyle(fontSize: 15)),

      content: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: TextField(
          controller: _controller,
          decoration: InputDecoration(hintText: 'Edit your task'),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            widget.onSave(_controller.text);
            Navigator.of(context).pop();
          },
          child: Text('Save'),
        ),
      ],
    );
  }
}
