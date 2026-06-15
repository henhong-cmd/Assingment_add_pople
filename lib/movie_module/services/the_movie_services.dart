import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../api_key.dart';
import '../models/the_movie_model.dart';
import '../models/movie_detail_model.dart';
import '../models/person_model.dart';
import '../models/person_detail_model.dart';
import '../models/movie_search_screen.dart';

class TheMovieService {
  final baseUrl = "https://api.themoviedb.org/3";
  
  final Map<String, String> _headers = {
    "Accept": "application/json",
  };

  // 1. Get Now Playing Movies
  Future<TheMovie> read() async {
    try {
      final url = Uri.parse("$baseUrl/movie/now_playing?language=en-US&page=1&api_key=$apiKey");
      final response = await http.get(url, headers: _headers);
      if (response.statusCode == 200) {
        return compute(theMovieFromJson, response.body);
      } else {
        throw Exception("Status code error: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // 2. Get Specific Movie Details
  Future<MovieDetail> get(String movieId) async {
    try {
      final url = Uri.parse("$baseUrl/movie/$movieId?language=en-US&api_key=$apiKey");
      final response = await http.get(url, headers: _headers);
      if (response.statusCode == 200) {
        return compute(movieDetailFromJson, response.body);
      } else {
        throw Exception("Status code error: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // 3. Get Popular Celebs / Stars
  Future<PersonPopular> getPopularPeople() async {
    try {
      final url = Uri.parse("$baseUrl/person/popular?language=en-US&page=1&api_key=$apiKey");
      final response = await http.get(url, headers: _headers);
      if (response.statusCode == 200) {
        return compute(peoplePopularFromJson, response.body);
      } else {
        throw Exception("Status code error: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // 4. Get Specific Actor Details
  Future<PersonDetail> getPersonDetail(String personId) async {
    try {
      final url = Uri.parse("$baseUrl/person/$personId?language=en-US&api_key=$apiKey");
      final response = await http.get(url, headers: _headers);
      if (response.statusCode == 200) {
        return compute(personDetailFromJson, response.body);
      } else {
        throw Exception("Status code error: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // 5. Search Movies Matrix
  Future<MovieseachScreen> search(String query) async {
    try {
      final q = Uri.encodeQueryComponent(query);
      final url = Uri.parse("$baseUrl/search/movie?language=en-US&page=1&include_adult=false&api_key=$apiKey&query=$q");
      final response = await http.get(url, headers: _headers);
      if (response.statusCode == 200) {
        return compute(movieseachScreenFromJson, response.body);
      } else {
        throw Exception("Status code error: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
