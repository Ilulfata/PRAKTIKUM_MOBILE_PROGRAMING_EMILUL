class GhibliFilm {
  // Atribut data film Studio Ghibli
  final String id;
  final String title;
  final String description;
  final String director;
  final String releaseDate;
  final String image;

  // Constructor untuk menginisialisasi data film
  GhibliFilm({
    required this.id,
    required this.title,
    required this.description,
    required this.director,
    required this.releaseDate,
    required this.image,
  });

  // Factory constructor untuk melakukan parsing dari JSON (Map) ke Object Dart
  factory GhibliFilm.fromJson(Map<String, dynamic> json) {
    return GhibliFilm(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      director: json['director'],
      releaseDate: json['release_date'], // Mapping kunci JSON 'release_date'
      image: json['image'], // Mapping kunci JSON 'image'
    );
  }
}
