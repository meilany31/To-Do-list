// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Wajib untuk Provider
import 'home_screen.dart';       // Impor tampilan utama
import 'TodoProvider.dart';      // Impor Provider lokal

void main() {
  runApp(
    // Inisialisasi Provider di sini agar dapat diakses secara global
    ChangeNotifierProvider(
      create: (context) => TodoProvider(), 
      child: const MyApp(), 
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Todo App',
      theme: ThemeData(
        // Perbaikan: Memastikan ColorScheme dipanggil dengan benar
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal), 
        useMaterial3: true,
      ),
      // home diatur ke MyHomePage yang diimpor dari home_screen.dart
      home: const MyHomePage(title: 'My Complete Todo List'), 
    );
  }
}
// Catatan: Pastikan Anda telah MENGHAPUS semua kode counter (MyHomePage lama) 
// dari file main.dart ini.
