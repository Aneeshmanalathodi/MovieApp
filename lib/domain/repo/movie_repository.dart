import '../entities/movie_entity.dart';
import '../entities/booking_entity.dart';

abstract class MovieRepository {
  Future<List<MovieEntity>> searchMovies(String query, int page);
  Future<MovieEntity> getMovieDetail(String imdbId);
  Future<void> createBooking(BookingEntity booking);
  Future<List<BookingEntity>> getBookings();
}