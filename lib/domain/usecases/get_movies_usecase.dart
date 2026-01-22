import 'package:movieexplorer/domain/repo/movie_repository.dart';

import '../entities/movie_entity.dart';

class GetMoviesUseCase {
  final MovieRepository repository;

  GetMoviesUseCase(this.repository);

  Future<List<MovieEntity>> call(String query, int page) async {
    return await repository.searchMovies(query, page);
  }
}