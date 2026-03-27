import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/movie_entity.dart';
import '../repositories/movies_repository.dart';

class SearchMoviesUseCase implements UseCase<List<MovieEntity>, String> {
  final MoviesRepository repository;

  const SearchMoviesUseCase(this.repository);

  @override
  Future<Either<Failure, List<MovieEntity>>> call(String params) {
    return repository.searchMovies(params);
  }
}
