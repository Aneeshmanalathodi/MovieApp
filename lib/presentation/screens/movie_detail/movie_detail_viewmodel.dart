import 'package:flutter/foundation.dart';

class MovieDetailViewModel with ChangeNotifier {
  int _selectedScheduleIndex = 0;
  
  int get selectedScheduleIndex => _selectedScheduleIndex;
  
  void setSelectedScheduleIndex(int index) {
    _selectedScheduleIndex = index;
    notifyListeners();
  }
}