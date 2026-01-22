import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movieexplorer/data/model/movie_model.dart';
import '../../core/constants/api_constants.dart';
import '../../core/errors/exceptions.dart';

abstract class MovieRemoteDataSource {
  Future<MovieListResponse> searchMovies(String query, int page);
  Future<MovieDetail> getMovieDetail(String imdbId);
}

class MovieRemoteDataSourceImpl implements MovieRemoteDataSource {
  final http.Client client;
  
  MovieRemoteDataSourceImpl({required this.client});
  
  @override
  Future<MovieListResponse> searchMovies(String query, int page) async {
    try {
      final response = await client.get(
        Uri.parse(ApiConstants.searchMovies(query, page)),
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['Response'] == 'True') {
          return MovieListResponse.fromJson(data);
        } else {
          throw NotFoundException(data['Error'] ?? 'No movies found');
        }
      } else {
        throw ServerException('Failed to load movies: ${response.statusCode}');
      }
    } catch (e) {
      if (e is NotFoundException) rethrow;
      throw NetworkException('Network error occurred: $e');
    }
  }
  
  @override
  Future<MovieDetail> getMovieDetail(String imdbId) async {
    try {
      final response = await client.get(
        Uri.parse(ApiConstants.movieDetail(imdbId)),
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['Response'] == 'True') {
          return MovieDetail.fromJson(data);
        } else {
          throw NotFoundException(data['Error'] ?? 'Movie not found');
        }
      } else {
        throw ServerException('Failed to load movie details: ${response.statusCode}');
      }
    } catch (e) {
      if (e is NotFoundException) rethrow;
      throw NetworkException('Network error occurred: $e');
    }
  }
}