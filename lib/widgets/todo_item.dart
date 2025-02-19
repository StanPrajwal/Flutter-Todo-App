import 'package:flutter/material.dart';
import '../models/todo_model.dart';

class TodoItem extends StatelessWidget {
  final Todo todo;
  final VoidCallback onDelete;
  final VoidCallback onToggle;
  final VoidCallback onEdit;

  const TodoItem({
    super.key,
    required this.todo,
    required this.onDelete,
    required this.onToggle,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        todo.task,
        style: TextStyle(
          decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
          color:
              todo.isCompleted ? Colors.red : Color.fromARGB(255, 31, 111, 34),
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(icon: Icon(Icons.edit), onPressed: onEdit),
          IconButton(
            icon: Icon(Icons.delete),
            onPressed: onDelete,
            color: Colors.red,
          ),
        ],
      ),
      leading: Checkbox(
        value: todo.isCompleted,
        activeColor:
            todo.isCompleted
                ? Colors.red
                : Colors.green, // Change checkbox color
        checkColor: Colors.white,
        onChanged: (value) {
          onToggle();
        },
      ),
    );
  }
}
