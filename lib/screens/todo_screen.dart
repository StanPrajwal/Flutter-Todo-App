import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/widgets/delete_todo.dart';
import 'package:todo_app/widgets/edit_todo.dart';
import '../models/todo_model.dart';
import '../widgets/todo_item.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  TodoScreenState createState() => TodoScreenState();
}

class TodoScreenState extends State<TodoScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Todo> _todos = [];

  void _addTodo() {
    String task = _controller.text;
    if (task.isNotEmpty) {
      setState(() {
        _todos.add(Todo(task: task, isCompleted: false));
      });
      _controller.clear();
    }
  }

  void _deletetask(index) {
    setState(() {
      _todos.removeAt(index);
    });
  }

  void _toggleTodoState(index) {
    setState(() {
      _todos[index].isCompleted = !_todos[index].isCompleted;
    });
  }

  void onSave(int index, String newTask) {
    setState(() {
      _todos[index].task = newTask;
    });
  }

  void _editTodo(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return Center(
          child: EditTodoDialog(
            initialText: _todos[index].task,
            onSave: (newTask) => onSave(index, newTask),
          ),
        );
      },
    );
  }

  void _showDeleteConfirmation(BuildContext context, VoidCallback onDelete) {
    showCupertinoDialog(
      context: context,
      builder: (context) => DeleteTodo(onConfirm: onDelete),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Todo App', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.teal[400],
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        // height: double.infinity,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 149, 193, 172),
        ),
        child: Column(
          children: [
            Row(
              spacing: 4,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      labelText: 'Enter task name',
                      floatingLabelStyle: TextStyle(color: Colors.black),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.teal,
                          width: 0.5,
                          style: BorderStyle.solid,
                        ),
                      ),
                    ),
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                SizedBox(height: 16),
                FloatingActionButton(
                  onPressed: _addTodo,
                  mini: true,
                  child: Icon(Icons.add),
                ),
              ],
            ),

            SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _todos.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color:
                          _todos[index].isCompleted
                              ? Colors.red[50]
                              : Colors.lightBlue[50],
                      border: Border.all(color: Colors.blueGrey, width: 1),
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                    ),

                    child: TodoItem(
                      todo: _todos[index],
                      onDelete:
                          () => _showDeleteConfirmation(
                            context,
                            () => _deletetask(index),
                          ),
                      onToggle: () => _toggleTodoState(index),
                      onEdit: () => _editTodo(index),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
