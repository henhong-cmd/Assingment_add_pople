import 'dart:convert';
import 'the_movie_model.dart';

// This is the top-level function your service file is looking for
MovieseachScreen movieseachScreenFromJson(String str) => MovieseachScreen.fromJson(json.decode(str));

class MovieseachScreen {
  final int page;
  final List<MovieItem> results;

  MovieseachScreen({required this.page, required this.results});

  factory MovieseachScreen.fromJson(Map<String, dynamic> json) => MovieseachScreen(
        page: json["page"] ?? 1,
        results: List<MovieItem>.from(
            (json["results"] as List? ?? []).map((x) => MovieItem.fromJson(x))),
      );
}
