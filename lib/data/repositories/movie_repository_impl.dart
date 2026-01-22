import 'package:movieexplorer/data/model/booking_model.dart';
import 'package:movieexplorer/domain/repo/movie_repository.dart';

import '../../core/errors/exceptions.dart';
import '../../domain/entities/movie_entity.dart';
import '../../domain/entities/booking_entity.dart';
import '../datasources/movie_remote_datasource.dart';
import '../datasources/local_datasource.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource remoteDataSource;
  final LocalDataSource localDataSource;

  MovieRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<MovieEntity>> searchMovies(String query, int page) async {
    try {
      final response = await remoteDataSource.searchMovies(query, page);
      if (response.search == null) return [];

      return response.search!
          .map(
            (movie) => MovieEntity(
              id: movie.imdbId,
              title: movie.title,
              year: movie.year,
              posterUrl: movie.poster,
              rating: _calculateRating(movie.title),
              genre: _getGenreFromTitle(movie.title),
            ),
          )
          .toList();
    } catch (e) {
      throw ServerException('Failed to search movies: $e');
    }
  }

  @override
  Future<MovieEntity> getMovieDetail(String imdbId) async {
    try {
      final movieDetail = await remoteDataSource.getMovieDetail(imdbId);

      return MovieEntity(
        id: movieDetail.imdbId,
        title: movieDetail.title,
        year: movieDetail.year,
        posterUrl: movieDetail.poster,
        rating: double.tryParse(movieDetail.imdbRating) ?? 7.5,
        duration: movieDetail.runtime,
        genre: movieDetail.genre,
        director: movieDetail.director,
        plot: movieDetail.plot,
        cast: movieDetail.actors != 'N/A' ? movieDetail.actors.split(', ') : [],
      );
    } catch (e) {
      // Return a mock movie if API fails
      return MovieEntity(
        id: imdbId,
        title: 'Avengers: End Game',
        year: '2019',
        posterUrl:
            'https://m.media-amazon.com/images/M/MV5BMTc5MDE2ODcwNV5BMl5BanBnXkFtZTgwMzI2NzQ2NzM@._V1_SX300.jpg',
        rating: 8.4,
        duration: '181 min',
        genre: 'Action, Adventure, Drama',
        director: 'Anthony Russo, Joe Russo',
        plot:
            'After the devastating events of Avengers: Infinity War (2018), the universe is in ruins. With the help of remaining allies, the Avengers assemble once more in order to reverse Thanos\' actions and restore balance to the universe.',
        cast: [
          'Robert Downey Jr.',
          'Chris Evans',
          'Mark Ruffalo',
          'Chris Hemsworth',
        ],
      );
    }
  }

  @override
  Future<void> createBooking(BookingEntity booking) async {
    try {
      final bookingModel = Booking(
        id: booking.id,
        movieId: booking.movieId,
        movieTitle: booking.movieTitle,
        moviePoster: booking.moviePoster,
        date: booking.date,
        time: booking.time,
        row: booking.row,
        seats: booking.seats,
        numberOfTickets: booking.numberOfTickets,
        totalPrice: booking.totalPrice,
        bookingTime: booking.bookingTime,
      );

      await localDataSource.saveBooking(bookingModel);
    } catch (e) {
      throw Exception('Failed to create booking: $e');
    }
  }

  @override
  Future<List<BookingEntity>> getBookings() async {
    try {
      final bookings = await localDataSource.getBookings();
      return bookings
          .map(
            (booking) => BookingEntity(
              id: booking.id,
              movieId: booking.movieId,
              movieTitle: booking.movieTitle,
              moviePoster: booking.moviePoster,
              date: booking.date,
              time: booking.time,
              row: booking.row,
              seats: booking.seats,
              numberOfTickets: booking.numberOfTickets,
              totalPrice: booking.totalPrice,
              bookingTime: booking.bookingTime,
            ),
          )
          .toList();
    } catch (e) {
      return [];
    }
  }

  double _calculateRating(String title) {
    if (title.toLowerCase().contains('avengers')) return 8.4;
    if (title.toLowerCase().contains('spider')) return 8.2;
    if (title.toLowerCase().contains('batman')) return 7.8;
    if (title.toLowerCase().contains('doctor')) return 7.5;
    return 7.0;
  }

  String _getGenreFromTitle(String title) {
    if (title.toLowerCase().contains('avengers'))
      return 'Action, Adventure, Drama';
    if (title.toLowerCase().contains('spider'))
      return 'Action, Adventure, Sci-Fi';
    if (title.toLowerCase().contains('batman')) return 'Action, Crime, Drama';
    if (title.toLowerCase().contains('doctor'))
      return 'Action, Adventure, Fantasy';
    return 'Action, Drama';
  }
}
