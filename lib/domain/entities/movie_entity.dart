import 'package:equatable/equatable.dart';

class MovieEntity extends Equatable {
  final String id;
  final String title;
  final String year;
  final String? posterUrl;
  final double? rating;
  final String? duration;
  final String? genre;
  final String? director;
  final String? plot;
  final List<String>? cast;
  
  const MovieEntity({
    required this.id,
    required this.title,
    required this.year,
    this.posterUrl,
    this.rating,
    this.duration,
    this.genre,
    this.director,
    this.plot,
    this.cast,
  });
  
  @override
  List<Object?> get props => [
    id,
    title,
    year,
    posterUrl,
    rating,
    duration,
    genre,
    director,
    plot,
    cast,
  ];
}

class ScheduleEntity extends Equatable {
  final String day;
  final String time;
  
  const ScheduleEntity({
    required this.day,
    required this.time,
  });
  
  @override
  List<Object?> get props => [day, time];
}