import 'package:flutter/material.dart';

class FavoritesProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _favorites = [];

  List<Map<String, dynamic>> get favorites => List.unmodifiable(_favorites);

  int get favoritesCount => _favorites.length;

  bool isFavorite(String title) {
    return _favorites.any((product) => product['title'] == title);
  }

  void toggleFavorite(Map<String, dynamic> product) {
    final index = _favorites.indexWhere((p) => p['title'] == product['title']);
    if (index != -1) {
      _favorites.removeAt(index);
    } else {
      _favorites.add(product);
    }
    notifyListeners();
  }
}
