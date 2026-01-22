import 'package:get_it/get_it.dart';
import 'package:movieexplorer/domain/repo/movie_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'data/datasources/movie_remote_datasource.dart';
import 'data/datasources/local_datasource.dart';
import 'data/repositories/movie_repository_impl.dart';
import 'domain/usecases/get_movies_usecase.dart';
import 'domain/usecases/get_movie_detail_usecase.dart';
import 'domain/usecases/create_booking_usecase.dart';
import 'presentation/state/movie_provider.dart';

final GetIt sl = GetIt.instance;

Future<void> init() async {
  // External
  sl.registerLazySingleton(() => http.Client());
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  
  // Data sources
  sl.registerLazySingleton<MovieRemoteDataSource>(
    () => MovieRemoteDataSourceImpl(client: sl()),
  );
  
  sl.registerLazySingleton<LocalDataSource>(
    () => LocalDataSourceImpl(sharedPreferences: sl()),
  );
  
  // Repositories
  sl.registerLazySingleton<MovieRepository>(
    () => MovieRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );
  
  // Use cases
  sl.registerLazySingleton(() => GetMoviesUseCase(sl()));
  sl.registerLazySingleton(() => GetMovieDetailUseCase(sl()));
  sl.registerLazySingleton(() => CreateBookingUseCase(sl()));
  
  // Providers
  sl.registerFactory(() => MovieProvider());
}