import 'package:equatable/equatable.dart';

class BookingEntity extends Equatable {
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
  
  const BookingEntity({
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
  
  @override
  List<Object?> get props => [id];
}