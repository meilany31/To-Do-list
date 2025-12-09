// lib/TodoProvider.dart
import 'package:flutter/material.dart';
import 'Todo.dart'; // Impor model data lokal

class TodoProvider with ChangeNotifier {
  List<Todo> _todos = [
    // Contoh data awal
    Todo(title: 'Selesaikan Tugas Flutter', isDone: false),
    Todo(title: 'Perbaiki Bug Impor', isDone: true),
    Todo(title: 'Belajar Provider', isDone: false),
  ];

  List<Todo> get todos => _todos;

  void addTodo(String title) {
    if (title.length < 3) return;
    _todos.add(Todo(title: title));
    notifyListeners(); // Beri tahu UI untuk di-rebuild
  }

  void toggleTodoStatus(int index) {
    _todos[index].isDone = !_todos[index].isDone;
    notifyListeners();
  }

  void removeTodo(int index) {
    _todos.removeAt(index);
    notifyListeners();
  }

  List<Todo> filterTodos(String filter) {
    if (filter == "Active") {
      return _todos.where((todo) => !todo.isDone).toList();
    } else if (filter == "Done") {
      return _todos.where((todo) => todo.isDone).toList();
    }
    return _todos; // Filter "All"
  }

  int countActiveTodos() {
    return _todos.where((todo) => !todo.isDone).length;
  }
}