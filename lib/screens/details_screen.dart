import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../services/api_service.dart';
import '../models/movie.dart';
import '../widgets/rating_bar.dart';
import '../localization_helper.dart';

class DetailsScreen extends StatefulWidget {
  final String imdbID;
  final String lang;

  const DetailsScreen({super.key, required this.imdbID, required this.lang});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  late Future<MovieDetail> _movieFuture;

  @override
  void initState() {
    super.initState();
    _loadMovie();
  }

  void _loadMovie() {
    setState(() {
      _movieFuture = ApiService().getMovieDetail(widget.imdbID);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(title: Text(AppText.get(widget.lang, 'desc'))),
      body: FutureBuilder<MovieDetail>(
        future: _movieFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFFFF6600)));
          } else if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Text("${AppText.get(widget.lang, 'error')}: ${snapshot.error}", style: const TextStyle(color: Colors.red)),
                   const SizedBox(height: 10),
                   ElevatedButton.icon(
                     onPressed: _loadMovie,
                     icon: const Icon(Icons.refresh),
                     label: const Text("Повторить"),
                   )
                ],
              )
            );
          } else if (snapshot.hasData) {
            final movie = snapshot.data!;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 300,
                    height: 450,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: theme.cardColor,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: CachedNetworkImage(
                        imageUrl: movie.poster,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => const Center(child: CircularProgressIndicator(color: Color(0xFFFF6600))),
                        errorWidget: (context, url, error) => const Icon(Icons.movie, size: 50, color: Colors.grey),
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(movie.title, style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 10),
                        
                        Row(
                          children: [
                            Text(movie.imdbRating, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFFFF6600))),
                            const SizedBox(width: 10),
                            RatingWidget(rating: movie.imdbRating),
                          ],
                        ),
                        const SizedBox(height: 20),

                        Text("${AppText.get(widget.lang, 'year')}: ${movie.year}", style: TextStyle(color: Colors.grey[600], fontSize: 16)),
                        Text("Жанр: ${movie.genre}", style: TextStyle(color: Colors.grey[600], fontSize: 16)),
                        const SizedBox(height: 20),
                        const Divider(color: Colors.grey),
                        const SizedBox(height: 20),
                        
                        Text(AppText.get(widget.lang, 'desc'), style: theme.textTheme.titleLarge),
                        const SizedBox(height: 10),
                        Text(movie.plot, style: theme.textTheme.bodyLarge?.copyWith(height: 1.5)),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}