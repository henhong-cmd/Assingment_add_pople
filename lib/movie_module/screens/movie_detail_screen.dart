import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../models/movie_detail_model.dart';
import '../services/the_movie_services.dart';

class MovieDetailScreen extends StatefulWidget {
  final String movieId;

  const MovieDetailScreen(this.movieId, {super.key});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  final TheMovieService _service = TheMovieService();
  late Future<MovieDetail> _futureData;

  @override
  void initState() {
    super.initState();
    _futureData = _service.get(widget.movieId);
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: const Text("Movie Detail")),
      body: Center(
        child: RefreshIndicator(
          onRefresh: () async {
            setState(() {
              _futureData = _service.get(widget.movieId);
            });
          },
          child: FutureBuilder<MovieDetail>(
            future: _futureData,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(snapshot.error.toString()),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () => setState(() => _futureData = _service.get(widget.movieId)),
                      child: const Text("RETRY"),
                    ),
                  ],
                );
              }

              if (snapshot.connectionState == ConnectionState.done && snapshot.hasData) {
                final item = snapshot.data!;
                return ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth > 1000 ? (screenWidth - 1000) / 2 : 12,
                    vertical: 12,
                  ),
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: CachedNetworkImage(
                        // FIXED: Corrected domain path base and added the required missing '$' indicator
                        imageUrl: "https://image.tmdb.org/t/p/w500/" + item.posterPath,
                        placeholder: (_, _) => Container(color: Colors.grey.shade300),
                        errorWidget: (_, _, _) => Container(
                          color: Colors.grey.shade800,
                          child: const Icon(Icons.broken_image, color: Colors.white30, size: 48),
                        ),
                        height: 450,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.movie),
                        title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      ),
                    ),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(item.overview, style: const TextStyle(fontSize: 15, height: 1.4)),
                      ),
                    ),
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.date_range),
                        title: Text("Release Date: ${item.releaseDate.day}/${item.releaseDate.month}/${item.releaseDate.year}"),
                      ),
                    ),
                  ],
                );
              }
              return const CircularProgressIndicator();
            },
          ),
        ),
      ),
    );
  }
}
