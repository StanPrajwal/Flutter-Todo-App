# Flutter Todo App

A cross-platform todo app built with Flutter and Dart. You can add, edit, complete and delete tasks. The code is split into a model, a screen and reusable widgets.

## Features

- Add tasks from a text field
- Mark tasks complete or incomplete
- Edit a task in a dialog (`EditTodoDialog`)
- Delete a task with a confirmation widget
- `ListView.builder` for rendering the list

## Tech stack

Flutter · Dart 3.7 · Material

Runs on Android, iOS, web, Windows, macOS and Linux.

## Project structure

```
lib/
├── main.dart
├── models/todo_model.dart      # Todo { task, isCompleted }
├── screens/todo_screen.dart    # state + list
└── widgets/
    ├── todo_item.dart
    ├── edit_todo.dart
    └── delete_todo.dart
```

## Run locally

```bash
flutter pub get
flutter run            # pick a connected device or emulator
```
