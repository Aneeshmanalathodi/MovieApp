import 'package:flutter/foundation.dart';

class BookingViewModel with ChangeNotifier {
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  String _selectedTime = '18:00';
  String _selectedRow = 'Row B';
  final List<String> _selectedSeats = [];
  
  DateTime get selectedDate => _selectedDate;
  String get selectedTime => _selectedTime;
  String get selectedRow => _selectedRow;
  List<String> get selectedSeats => _selectedSeats;
  
  void setSelectedDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }
  
  void setSelectedTime(String time) {
    _selectedTime = time;
    notifyListeners();
  }
  
  void setSelectedRow(String row) {
    _selectedRow = row;
    notifyListeners();
  }
  
  void toggleSeat(String seat) {
    if (_selectedSeats.contains(seat)) {
      _selectedSeats.remove(seat);
    } else {
      _selectedSeats.add(seat);
    }
    notifyListeners();
  }
  
  void clearSelection() {
    _selectedSeats.clear();
    notifyListeners();
  }
}