import 'package:flutter/material.dart';
import '../screens/login_screen.dart';
import '../screens/home_screen.dart';
import '../screens/form_screen.dart';
import '../models/note_model.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Rute halaman awal (Login)
      case '/':
        return MaterialPageRoute(
          builder: (context) => const LoginScreen(),
          settings: settings,
        );

      // Rute halaman utama
      case '/home':
        return MaterialPageRoute(
          builder: (context) => const HomeScreen(),
          settings: settings,
        );

      // Rute halaman tambah/edit catatan
      case '/form':
        final args = settings.arguments;

        // Mengecek apakah ada argumen (objek Note) untuk mode edit
        if (args is Note) {
          return MaterialPageRoute(
            builder: (context) => FormScreen(initialNote: args),
            settings: settings,
          );
        } else if (args == null) {
          return MaterialPageRoute(
            builder: (context) => const FormScreen(),
            settings: settings,
          );
        }

        // Pesan error jika tipe argumen salah
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: const Center(child: Text('Invalid arguments type')),
          ),
        );

      // Halaman default jika rute tidak ditemukan
      default:
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('404')),
            body: Center(child: Text('Route ${settings.name} not found')),
          ),
        );
    }
  }
}
