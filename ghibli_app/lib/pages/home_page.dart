import 'package:flutter/material.dart';
import '../models/ghibli_film.dart';
import '../services/ghibli_service.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final GhibliService service = GhibliService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Studio Ghibli'), centerTitle: true),
      // FutureBuilder digunakan untuk menangani data asynchronous dari API
      body: FutureBuilder<List<GhibliFilm>>(
        future: service.fetchFilms(),
        builder: (context, snapshot) {
          // Menampilkan indikator loading saat data sedang diambil
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Menampilkan pesan error jika terjadi kegagalan pengambilan data
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final films = snapshot.data!;

          // GridView.builder untuk menampilkan daftar film dalam bentuk kotak
          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount:
                  2, // Mengatur tampilan menjadi 2 kolom agar lebih proporsional
              childAspectRatio: 0.65, // Mengatur rasio tinggi dan lebar kotak
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: films.length,
            itemBuilder: (context, index) {
              final film = films[index];

              return GestureDetector(
                // Navigasi ke halaman detail saat item film ditekan
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DetailPage(film: film)),
                  );
                },
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Menampilkan gambar film dari URL
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(12),
                          ),
                          child: Image.network(
                            film.image,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      // Menampilkan judul film
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          film.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
