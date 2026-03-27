import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/movie_entity.dart';

abstract class MoviesRepository {
  Future<Either<Failure, List<MovieEntity>>> getPopularMovies();
  Future<Either<Failure, List<MovieEntity>>> getMoviesByCategory(String category);
  Future<Either<Failure, List<MovieEntity>>> searchMovies(String query);
  Future<Either<Failure, MovieEntity>> getMovieDetails(String id);
  Future<Either<Failure, List<MovieEntity>>> getSimilarMovies(String id);
}
