import 'package:movieexplorer/domain/repo/movie_repository.dart';

import '../entities/movie_entity.dart';

class GetMovieDetailUseCase {
  final MovieRepository repository;

  GetMovieDetailUseCase(this.repository);

  Future<MovieEntity> call(String movieId) async {
    return await repository.getMovieDetail(movieId);
  }
}