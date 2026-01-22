import 'package:flutter/foundation.dart';

class OnboardingViewModel with ChangeNotifier {
  int _currentPage = 0;
  
  int get currentPage => _currentPage;
  
  void setCurrentPage(int page) {
    _currentPage = page;
    notifyListeners();
  }
  
  bool get isLastPage => _currentPage == 2;
}