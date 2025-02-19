import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DeleteTodo extends StatelessWidget {
  final VoidCallback onConfirm;

  const DeleteTodo({super.key, required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: Text(
        "Delete Todo",
        style: TextStyle(color: Colors.redAccent, fontSize: 20),
      ),
      content: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Text(
          "Are you sure you want to delete this todo?",
          style: TextStyle(color: Colors.blueGrey, fontSize: 13),
        ),
      ),
      actions: [
        CupertinoDialogAction(
          child: Text("Cancel", style: TextStyle(color: Colors.teal)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        CupertinoDialogAction(
          child: Text(
            "Delete",
            style: TextStyle(color: CupertinoColors.destructiveRed),
          ),
          onPressed: () {
            onConfirm(); // Calls delete function
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}
