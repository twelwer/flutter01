class AppText {
  static const Map<String, Map<String, String>> _localizedValues = {
    'ru': {
      'title': 'Каталог фильмов', 
      'searchHint': 'Фильмы, сериалы...',
      'searchBtn': 'Поиск',
      'notFound': 'Ничего не найдено',
      'error': 'Ошибка сети',
      'year': 'Год',
      'rating': 'Рейтинг',
      'desc': 'Описание',
      'loading': 'Загрузка...',
    },
    'en': {
      'title': 'Movie Catalog',
      'searchHint': 'Movies, TV shows...',
      'searchBtn': 'Search',
      'notFound': 'Nothing found',
      'error': 'Network error',
      'year': 'Year',
      'rating': 'Rating',
      'desc': 'Description',
      'loading': 'Loading...',
    },
  };

  static String get(String code, String key) {
    return _localizedValues[code]?[key] ?? key;
  }
}