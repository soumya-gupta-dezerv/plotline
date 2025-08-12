import 'package:get_it/get_it.dart';
import '../api/api_service.dart';
import '../../features/movies/repository/movie_repository.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerLazySingleton<ApiService>(() => ApiService());
  sl.registerLazySingleton<MovieRepository>(() => MovieRepository(sl()));
}
