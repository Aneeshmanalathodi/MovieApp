

import 'dart:convert';
import 'package:movieexplorer/data/model/booking_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class LocalDataSource {
  Future<void> saveBooking(Booking booking);
  Future<List<Booking>> getBookings();
  Future<void> clearBookings();
}

class LocalDataSourceImpl implements LocalDataSource {
  final SharedPreferences sharedPreferences;
  
  LocalDataSourceImpl({required this.sharedPreferences});
  
  @override
  Future<void> saveBooking(Booking booking) async {
    try {
      final bookings = await getBookings();
      bookings.add(booking);
      final bookingsJson = bookings.map((b) => b.toJson()).toList();
      await sharedPreferences.setString('bookings', jsonEncode(bookingsJson));
    } catch (e) {
      throw Exception('Failed to save booking: $e');
    }
  }
  
  @override
  Future<List<Booking>> getBookings() async {
    try {
      final bookingsJson = sharedPreferences.getString('bookings');
      if (bookingsJson == null || bookingsJson.isEmpty) return [];
      
      final List<dynamic> bookingsList = jsonDecode(bookingsJson);
      return bookingsList.map((json) => Booking.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }
  
  @override
  Future<void> clearBookings() async {
    await sharedPreferences.remove('bookings');
  }
}