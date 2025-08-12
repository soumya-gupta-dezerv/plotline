import '../../../core/api/api_service.dart';

class MovieRepository {
  final ApiService apiService;
  MovieRepository(this.apiService);

  Future<dynamic> getPopularMovies() async {
    final response = await apiService.get('/movie/popular');
    return response.data;
  }
}
