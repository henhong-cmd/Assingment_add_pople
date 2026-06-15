import 'dart:convert';

TheMovie theMovieFromJson(String str) => TheMovie.fromJson(json.decode(str));

class TheMovie {
  final int page;
  final List<MovieItem> results;

  TheMovie({required this.page, required this.results});

  factory TheMovie.fromJson(Map<String, dynamic> json) => TheMovie(
        page: json["page"] ?? 1,
        results: List<MovieItem>.from(
            (json["results"] as List? ?? []).map((x) => MovieItem.fromJson(x))),
      );
}

class MovieItem {
  final int id;
  final String title;
  final String overview;
  final String posterPath;

  MovieItem({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
  });

  factory MovieItem.fromJson(Map<String, dynamic> json) => MovieItem(
        id: json["id"] ?? 0,
        title: json["title"] ?? "",
        overview: json["overview"] ?? "",
        posterPath: json["poster_path"] ?? "", // FIXED: Maps the snake_case API response safely
      );
}
