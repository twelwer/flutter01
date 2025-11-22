import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movie_catalog/widgets/rating_bar.dart';
import 'package:movie_catalog/models/movie.dart';

void main() {
  test('Movie model parses JSON correctly', () {
    final json = {
      'Title': 'Test Movie',
      'Year': '2023',
      'Poster': 'url',
      'imdbID': 'tt12345'
    };
    final movie = Movie.fromJson(json);
    
    expect(movie.title, 'Test Movie');
    expect(movie.year, '2023');
    expect(movie.imdbID, 'tt12345');
  });

  testWidgets('Rating widget shows correct stars', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: RatingWidget(rating: '5.0'), 
      ),
    ));
    expect(find.text('5.0 / 10'), findsOneWidget);
    expect(find.byIcon(Icons.star), findsOneWidget);
  });
}