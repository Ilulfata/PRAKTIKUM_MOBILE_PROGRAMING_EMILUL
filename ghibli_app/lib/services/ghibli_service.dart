import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/ghibli_film.dart';

class GhibliService {
  // Alamat URL API Studio Ghibli
  final String url = 'https://ghibliapi.vercel.app/films';

  // Fungsi untuk mengambil data film secara asynchronous
  Future<List<GhibliFilm>> fetchFilms() async {
    // Melakukan HTTP GET request ke server
    final response = await http.get(Uri.parse(url));

    // Cek jika koneksi berhasil (status code 200)
    if (response.statusCode == 200) {
      // Decode data JSON dari server
      final List data = json.decode(response.body);

      // Mengubah setiap item JSON menjadi objek GhibliFilm menggunakan model
      return data.map((e) => GhibliFilm.fromJson(e)).toList();
    } else {
      // Jika gagal, tampilkan pesan error
      throw Exception('Gagal mengambil data film');
    }
  }
}
