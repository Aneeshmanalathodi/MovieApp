import 'dart:convert';
import 'package:equatable/equatable.dart';

class Booking extends Equatable {
  final String id;
  final String movieId;
  final String movieTitle;
  final String moviePoster;
  final DateTime date;
  final String time;
  final String row;
  final List<String> seats;
  final int numberOfTickets;
  final double totalPrice;
  final DateTime bookingTime;
  
  const Booking({
    required this.id,
    required this.movieId,
    required this.movieTitle,
    required this.moviePoster,
    required this.date,
    required this.time,
    required this.row,
    required this.seats,
    required this.numberOfTickets,
    required this.totalPrice,
    required this.bookingTime,
  });
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'movieId': movieId,
      'movieTitle': movieTitle,
      'moviePoster': moviePoster,
      'date': date.toIso8601String(),
      'time': time,
      'row': row,
      'seats': jsonEncode(seats),
      'numberOfTickets': numberOfTickets,
      'totalPrice': totalPrice,
      'bookingTime': bookingTime.toIso8601String(),
    };
  }
  
  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id']?.toString() ?? '',
      movieId: json['movieId']?.toString() ?? '',
      movieTitle: json['movieTitle']?.toString() ?? '',
      moviePoster: json['moviePoster']?.toString() ?? '',
      date: DateTime.tryParse(json['date']?.toString() ?? '') ?? DateTime.now(),
      time: json['time']?.toString() ?? '',
      row: json['row']?.toString() ?? '',
      seats: List<String>.from(jsonDecode(json['seats']?.toString() ?? '[]')),
      numberOfTickets: (json['numberOfTickets'] as num?)?.toInt() ?? 0,
      totalPrice: (json['totalPrice'] as num?)?.toDouble() ?? 0.0,
      bookingTime: DateTime.tryParse(json['bookingTime']?.toString() ?? '') ?? DateTime.now(),
    );
  }
  
  @override
  List<Object?> get props => [id];
}