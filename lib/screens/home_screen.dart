import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/movie.dart';
import '../widgets/movie_card.dart';
import 'details_screen.dart';
import '../localization_helper.dart';

class HomeScreen extends StatefulWidget {
  final String lang;
  final VoidCallback onLangToggle;
  final VoidCallback toggleTheme;
  final bool isDark;

  const HomeScreen({
    super.key, 
    required this.lang, 
    required this.onLangToggle,
    required this.toggleTheme,
    required this.isDark,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();
  final ApiService _apiService = ApiService();
  final ScrollController _scrollController = ScrollController();

  List<Movie> _movies = [];
  bool _isLoading = false;
  String _error = '';
  int _currentPage = 1;
  String _currentQuery = 'Batman';

  @override
  void initState() {
    super.initState();
    _searchMovies();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200 && !_isLoading) {
      _searchMovies(loadMore: true);
    }
  }

  Future<void> _searchMovies({bool loadMore = false}) async {
    if (loadMore) {
      _currentPage++;
    } else {
      _currentPage = 1;
      _movies.clear();
    }

    setState(() {
      _isLoading = true;
      _error = '';
    });

    try {
      final newMovies = await _apiService.searchMovies(_currentQuery, _currentPage);
      setState(() {
        _movies.addAll(newMovies);
      });
    } catch (e) {
      setState(() {
        if (!loadMore) _error = AppText.get(widget.lang, 'error');
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppText.get(widget.lang, 'title'),
          style: const TextStyle(color: Color(0xFFFF6600)),
        ),
        actions: [
          IconButton(
            icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.toggleTheme,
            tooltip: "Сменить тему",
          ),
          TextButton(
            onPressed: widget.onLangToggle,
            child: Text(widget.lang.toUpperCase(), style: TextStyle(color: theme.textTheme.bodyLarge?.color)),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16.0),
            color: theme.scaffoldBackgroundColor,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    style: theme.textTheme.bodyMedium,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      hintText: AppText.get(widget.lang, 'searchHint'),
                      fillColor: theme.inputDecorationTheme.fillColor,
                    ),
                    onSubmitted: (_) {
                       if (_controller.text.isNotEmpty) {
                        _currentQuery = _controller.text;
                        _searchMovies();
                      }
                    },
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF6600),
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () {
                    if (_controller.text.isNotEmpty) {
                      _currentQuery = _controller.text;
                      _searchMovies();
                    }
                  },
                  child: Text(AppText.get(widget.lang, 'searchBtn'), style: const TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
          
          if (_error.isNotEmpty && _movies.isEmpty) 
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.wifi_off, size: 60, color: Colors.grey),
                    const SizedBox(height: 16),
                    Text(_error, style: const TextStyle(fontSize: 18, color: Colors.red)),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () => _searchMovies(),
                      icon: const Icon(Icons.refresh),
                      label: const Text("Повторить"),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[800], foregroundColor: Colors.white),
                    )
                  ],
                ),
              )
            ),
            
          Expanded(
            child: _movies.isEmpty && !_isLoading && _error.isEmpty
                ? Center(child: Text(AppText.get(widget.lang, 'notFound'), style: const TextStyle(color: Colors.grey)))
                : GridView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(10),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      mainAxisSpacing: 15,
                      crossAxisSpacing: 15,
                      childAspectRatio: 0.65,
                    ),
                    itemCount: _movies.length + (_isLoading ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == _movies.length) {
                        return const Center(child: CircularProgressIndicator(color: Color(0xFFFF6600)));
                      }
                      return MovieCard(
                        movie: _movies[index],
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailsScreen(imdbID: _movies[index].imdbID, lang: widget.lang),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}