class ApiConstants {
  static const String baseUrl = 'https://www.omdbapi.com';
  static const String apiKey = '4578b70e'; 
  
  static String searchMovies(String query, int page) {
    return '$baseUrl/?apikey=$apiKey&s=${Uri.encodeComponent(query)}&page=$page';
  }
  
  static String movieDetail(String imdbId) {
    return '$baseUrl/?apikey=$apiKey&i=$imdbId&plot=full';
  }
}