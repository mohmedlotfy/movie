import '../models/movie_model.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_constants.dart';

abstract class MoviesRemoteDataSource {
  Future<List<MovieModel>> getPopularMovies();
  Future<List<MovieModel>> getMoviesByCategory(String category);
  Future<List<MovieModel>> searchMovies(String query);
  Future<MovieModel> getMovieDetails(String id);
  Future<List<MovieModel>> getSimilarMovies(String id);
}

class MoviesRemoteDataSourceImpl implements MoviesRemoteDataSource {
  final ApiClient apiClient;

  MoviesRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<MovieModel>> getPopularMovies() async {
    final response = await apiClient.dio.get(
      ApiConstants.listMovies,
      queryParameters: {
        'sort_by': 'download_count',
        'limit': 20,
      },
    );

    if (response.statusCode == 200 && response.data['status'] == 'ok') {
      final List moviesList = response.data['data']['movies'] ?? [];
      return moviesList.map((m) => MovieModel.fromJson(m)).toList();
    } else {
      throw Exception(response.data['status_message'] ?? 'Failed to load movies');
    }
  }

  @override
  Future<List<MovieModel>> getMoviesByCategory(String category) async {
    final response = await apiClient.dio.get(
      ApiConstants.listMovies,
      queryParameters: {
        'genre': category == 'All' ? '' : category,
        'limit': 20,
      },
    );

    if (response.statusCode == 200 && response.data['status'] == 'ok') {
      final List moviesList = response.data['data']['movies'] ?? [];
      return moviesList.map((m) => MovieModel.fromJson(m)).toList();
    } else {
      throw Exception(response.data['status_message'] ?? 'Failed to load movies');
    }
  }

  @override
  Future<List<MovieModel>> searchMovies(String query) async {
    final response = await apiClient.dio.get(
      ApiConstants.listMovies,
      queryParameters: {
        'query_term': query,
        'limit': 20,
      },
    );

    if (response.statusCode == 200 && response.data['status'] == 'ok') {
      final List moviesList = response.data['data']['movies'] ?? [];
      return moviesList.map((m) => MovieModel.fromJson(m)).toList();
    } else {
      throw Exception(response.data['status_message'] ?? 'Failed to search movies');
    }
  }

  @override
  Future<MovieModel> getMovieDetails(String id) async {
    final response = await apiClient.dio.get(
      ApiConstants.movieDetails,
      queryParameters: {
        'movie_id': id,
        'with_images': true,
        'with_cast': true,
      },
    );

    if (response.statusCode == 200 && response.data['status'] == 'ok') {
      final movieData = response.data['data']['movie'];
      return MovieModel.fromJson(movieData);
    } else {
      throw Exception(response.data['status_message'] ?? 'Failed to load movie details');
    }
  }

  @override
  Future<List<MovieModel>> getSimilarMovies(String id) async {
    final response = await apiClient.dio.get(
      ApiConstants.movieSuggestions,
      queryParameters: {
        'movie_id': id,
      },
    );

    if (response.statusCode == 200 && response.data['status'] == 'ok') {
      final List moviesList = response.data['data']['movies'] ?? [];
      return moviesList.map((m) => MovieModel.fromJson(m)).toList();
    } else {
      return []; // Suggestion failure shouldn't break the whole page
    }
  }
}


