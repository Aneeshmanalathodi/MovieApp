import 'dart:convert';

import 'package:equatable/equatable.dart';

MovieListResponse movieListResponseFromJson(String str) =>
    MovieListResponse.fromJson(json.decode(str));

String movieListResponseToJson(MovieListResponse data) =>
    json.encode(data.toJson());

class MovieListResponse extends Equatable {
  final List<Movie>? search;
  final String? totalResults;
  final String? response;
  final String? error;

  const MovieListResponse({
    this.search,
    this.totalResults,
    this.response,
    this.error,
  });

  factory MovieListResponse.fromJson(Map<String, dynamic> json) =>
      MovieListResponse(
        search: json["Search"] == null
            ? []
            : List<Movie>.from(json["Search"]!.map((x) => Movie.fromJson(x))),
        totalResults: json["totalResults"],
        response: json["Response"],
        error: json["Error"],
      );

  Map<String, dynamic> toJson() => {
    "Search": search == null
        ? []
        : List<dynamic>.from(search!.map((x) => x.toJson())),
    "totalResults": totalResults,
    "Response": response,
    "Error": error,
  };

  @override
  List<Object?> get props => [search, totalResults, response, error];
}

class Movie extends Equatable {
  final String title;
  final String year;
  final String imdbId;
  final String type;
  final String poster;

  const Movie({
    required this.title,
    required this.year,
    required this.imdbId,
    required this.type,
    required this.poster,
  });

  factory Movie.fromJson(Map<String, dynamic> json) => Movie(
    title: json["Title"] ?? "Unknown Title",
    year: json["Year"] ?? "Unknown Year",
    imdbId: json["imdbID"] ?? "",
    type: json["Type"] ?? "movie",
    poster: json["Poster"] != "N/A"
        ? json["Poster"]
        : StringUtils.getPlaceholderPoster(),
  );

  Map<String, dynamic> toJson() => {
    "Title": title,
    "Year": year,
    "imdbID": imdbId,
    "Type": type,
    "Poster": poster,
  };

  @override
  List<Object?> get props => [title, year, imdbId, type, poster];
}

MovieDetail movieDetailFromJson(String str) =>
    MovieDetail.fromJson(json.decode(str));

String movieDetailToJson(MovieDetail data) => json.encode(data.toJson());

class MovieDetail extends Equatable {
  final String title;
  final String year;
  final String rated;
  final String released;
  final String runtime;
  final String genre;
  final String director;
  final String writer;
  final String actors;
  final String plot;
  final String language;
  final String country;
  final String awards;
  final String poster;
  final String metascore;
  final String imdbRating;
  final String imdbVotes;
  final String imdbId;
  final String type;
  final String response;

  const MovieDetail({
    required this.title,
    required this.year,
    required this.rated,
    required this.released,
    required this.runtime,
    required this.genre,
    required this.director,
    required this.writer,
    required this.actors,
    required this.plot,
    required this.language,
    required this.country,
    required this.awards,
    required this.poster,
    required this.metascore,
    required this.imdbRating,
    required this.imdbVotes,
    required this.imdbId,
    required this.type,
    required this.response,
  });

  factory MovieDetail.fromJson(Map<String, dynamic> json) => MovieDetail(
    title: json["Title"] ?? "Unknown Title",
    year: json["Year"] ?? "Unknown Year",
    rated: json["Rated"] ?? "N/A",
    released: json["Released"] ?? "N/A",
    runtime: json["Runtime"] ?? "N/A",
    genre: json["Genre"] ?? "N/A",
    director: json["Director"] ?? "N/A",
    writer: json["Writer"] ?? "N/A",
    actors: json["Actors"] ?? "N/A",
    plot: json["Plot"] ?? "N/A",
    language: json["Language"] ?? "N/A",
    country: json["Country"] ?? "N/A",
    awards: json["Awards"] ?? "N/A",
    poster: json["Poster"] != "N/A"
        ? json["Poster"]
        : StringUtils.getPlaceholderPoster(),
    metascore: json["Metascore"] ?? "N/A",
    imdbRating: json["imdbRating"] ?? "N/A",
    imdbVotes: json["imdbVotes"] ?? "N/A",
    imdbId: json["imdbID"] ?? "",
    type: json["Type"] ?? "movie",
    response: json["Response"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "Title": title,
    "Year": year,
    "Rated": rated,
    "Released": released,
    "Runtime": runtime,
    "Genre": genre,
    "Director": director,
    "Writer": writer,
    "Actors": actors,
    "Plot": plot,
    "Language": language,
    "Country": country,
    "Awards": awards,
    "Poster": poster,
    "Metascore": metascore,
    "imdbRating": imdbRating,
    "imdbVotes": imdbVotes,
    "imdbID": imdbId,
    "Type": type,
    "Response": response,
  };

  @override
  List<Object?> get props => [
    title,
    year,
    rated,
    released,
    runtime,
    genre,
    director,
    writer,
    actors,
    plot,
    language,
    country,
    awards,
    poster,
    metascore,
    imdbRating,
    imdbVotes,
    imdbId,
    type,
    response,
  ];
}

// Helper class for StringUtils
class StringUtils {
  static String getPlaceholderPoster() {
    return 'https://via.placeholder.com/300x450/cccccc/333333?text=No+Poster';
  }
}
