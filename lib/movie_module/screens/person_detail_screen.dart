import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../models/person_detail_model.dart';
import '../services/the_movie_services.dart';

class PersonDetailScreen extends StatefulWidget {
  final String personId;

  const PersonDetailScreen({required this.personId, super.key});

  @override
  State<PersonDetailScreen> createState() => _PersonDetailScreenState();
}

class _PersonDetailScreenState extends State<PersonDetailScreen> {
  final TheMovieService _service = TheMovieService();
  late Future<PersonDetail> _futureData;

  @override
  void initState() {
    super.initState();
    _futureData = _service.getPersonDetail(widget.personId);
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: const Text("Person Detail")),
      body: Center(
        child: RefreshIndicator(
          onRefresh: () async {
            setState(() {
              _futureData = _service.getPersonDetail(widget.personId);
            });
          },
          child: FutureBuilder<PersonDetail>(
            future: _futureData,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(snapshot.error.toString(), textAlign: TextAlign.center),
                  ),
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
                    // Profile Image Container Card
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: CachedNetworkImage(
                        imageUrl: "https://image.tmdb.org/t/p/w500/" + item.profilePath,
                        placeholder: (_, _) => Container(color: Colors.grey.shade300),
                        errorWidget: (_, _, _) => Container(
                          color: Colors.grey.shade800,
                          height: 450,
                          child: const Icon(Icons.person, color: Colors.white30, size: 64),
                        ),
                        height: 450,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 12),
                    
                    // Name Card
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.star),
                        title: Text(
                          item.name.isNotEmpty ? item.name : "Unknown Name", 
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                      ),
                    ),
                    
                    // Biography Card
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Biography", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            const SizedBox(height: 8),
                            Text(
                              item.biography.isNotEmpty ? item.biography : "No biography available.", 
                              style: const TextStyle(fontSize: 15, height: 1.4),
                            ),
                          ],
                        ),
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
