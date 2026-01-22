import 'package:flutter/foundation.dart';

class HomeViewModel with ChangeNotifier {
  String _selectedCategory = 'avengers';
  
  String get selectedCategory => _selectedCategory;
  
  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }
}