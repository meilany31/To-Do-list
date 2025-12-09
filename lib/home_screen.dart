// lib/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Wajib untuk Provider.of dan Consumer
import 'TodoProvider.dart';             // Akses kelas TodoProvider
import 'Todo.dart';                     // Akses model Todo

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _titleController = TextEditingController();
  String _currentFilter = "All"; // State UI lokal untuk filter

  // Fungsi untuk menampilkan dialog tambah tugas baru
  void _showAddTodoDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Add New Task'),
          content: TextField(
            controller: _titleController,
            autofocus: true,
            decoration: const InputDecoration(hintText: "Enter task title"),
          ),
          actions: [
            TextButton(
              child: const Text('CANCEL'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('ADD'),
              onPressed: () {
                // Panggil addTodo dari provider (listen: false)
                Provider.of<TodoProvider>(context, listen: false).addTodo(_titleController.text);
                _titleController.clear();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Gunakan Provider.of di sini (listen: true secara default) untuk mendapatkan data
    final todoProvider = Provider.of<TodoProvider>(context);
    final List<Todo> filteredTodos = todoProvider.filterTodos(_currentFilter);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary, // Warna dari tema
        title: Text(widget.title),
        actions: [
          // Menu Filter
          PopupMenuButton<String>(
            initialValue: _currentFilter,
            onSelected: (String result) {
              setState(() {
                _currentFilter = result; // Update state UI lokal
              });
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(value: 'All', child: Text('All Tasks')),
              const PopupMenuItem<String>(value: 'Active', child: Text('Active Only')),
              const PopupMenuItem<String>(value: 'Done', child: Text('Done Only')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Status Count
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              '${todoProvider.countActiveTodos()} tasks remaining in total',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          // Daftar Tugas yang Difilter
          Expanded(
            child: ListView.builder(
              itemCount: filteredTodos.length,
              itemBuilder: (context, index) {
                final todo = filteredTodos[index];
                // Dapatkan indeks asli (dibutuhkan untuk toggle/remove)
                final originalIndex = todoProvider.todos.indexOf(todo); 
                
                return ListTile(
                  title: Text(
                    todo.title,
                    style: TextStyle(
                      decoration: todo.isDone ? TextDecoration.lineThrough : null,
                      color: todo.isDone ? Colors.grey : Colors.black,
                    ),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Tombol Hapus
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          // Panggil removeTodo dari provider
                          todoProvider.removeTodo(originalIndex);
                        },
                      ),
                      // Checkbox Toggle Status
                      Checkbox(
                        value: todo.isDone,
                        onChanged: (bool? newValue) {
                          // Panggil toggleTodoStatus dari provider
                          todoProvider.toggleTodoStatus(originalIndex);
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTodoDialog,
        tooltip: 'Add Task',
        child: const Icon(Icons.add),
      ),
    );
  }
}