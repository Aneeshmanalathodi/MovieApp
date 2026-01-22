

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/datasources/movie_remote_datasource.dart';
import '../../data/datasources/local_datasource.dart';
import '../../data/repositories/movie_repository_impl.dart';
import '../../domain/entities/movie_entity.dart';
import '../../domain/entities/booking_entity.dart';

class MovieProvider with ChangeNotifier {
  late MovieRepositoryImpl _movieRepository;
  List<MovieEntity> _movies = [];
  List<MovieEntity> _trendingMovies = [];
  List<MovieEntity> _upcomingMovies = [];
  List<BookingEntity> _bookings = [];
  bool _isLoading = false;
  String _error = '';
  String _searchQuery = 'avengers';
  bool _initialized = false;

  MovieProvider() {
    _initRepository();
  }

  Future<void> _initRepository() async {
    try {
      final sharedPreferences = await SharedPreferences.getInstance();
      _movieRepository = MovieRepositoryImpl(
        remoteDataSource: MovieRemoteDataSourceImpl(
          client: http.Client(),
        ),
        localDataSource: LocalDataSourceImpl(sharedPreferences: sharedPreferences),
      );
      _initialized = true;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to initialize repository: $e';
      notifyListeners();
    }
  }

  Future<void> _ensureInitialized() async {
    if (!_initialized) {
      await _initRepository();
    }
  }

  List<MovieEntity> get movies => _movies;
  List<MovieEntity> get trendingMovies => _trendingMovies;
  List<MovieEntity> get upcomingMovies => _upcomingMovies;
  List<BookingEntity> get bookings => _bookings;
  bool get isLoading => _isLoading;
  String get error => _error;
  String get searchQuery => _searchQuery;
  bool get isInitialized => _initialized;

  Future<void> searchMovies(String query) async {
    await _ensureInitialized();
    
    if (!_initialized) {
      _error = 'Repository not initialized';
      notifyListeners();
      return;
    }

    _isLoading = true;
    _error = '';
    _searchQuery = query;
    notifyListeners();

    try {
      _movies = await _movieRepository.searchMovies(query, 1);
      _loadTrendingMovies();
      _loadUpcomingMovies();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadInitialData() async {
    await _ensureInitialized();
    
    if (!_initialized) {
      _error = 'Repository not initialized';
      notifyListeners();
      return;
    }

    await searchMovies('avengers');
    await _loadBookings();
  }

  void _loadTrendingMovies() {
    _trendingMovies = _movies.take(3).toList();
    notifyListeners();
  }

  void _loadUpcomingMovies() {
    _upcomingMovies = _movies.length > 3 ? _movies.sublist(3, 6) : [];
    notifyListeners();
  }

  Future<void> _loadBookings() async {
    try {
      if (_movieRepository != null) {
        _bookings = await _movieRepository.getBookings();
        notifyListeners();
      }
    } catch (e) {
      // Handle error silently
      print('Error loading bookings: $e');
    }
  }

  Future<void> createBooking(BookingEntity booking) async {
    await _ensureInitialized();
    
    if (!_initialized) {
      _error = 'Repository not initialized';
      notifyListeners();
      return;
    }

    try {
      await _movieRepository.createBooking(booking);
      _bookings.add(booking);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  void clearError() {
    _error = '';
    notifyListeners();
  }
}

