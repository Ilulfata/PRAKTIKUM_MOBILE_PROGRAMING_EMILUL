import 'package:flutter/material.dart';
import 'pages/home_page.dart'; // Menghubungkan ke halaman utama yang berisi daftar film

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ghibli App',
      // Menghilangkan banner "debug" di pojok kanan atas layar
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // Menggunakan standar desain Material 3 yang lebih modern
        useMaterial3: true,
      ),
      // Menetapkan HomePage sebagai halaman pertama yang muncul
      home: HomePage(),
    );
  }
}
