import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/movie_entity.dart';
import '../repositories/movies_repository.dart';

class GetMoviesByCategoryUseCase implements UseCase<List<MovieEntity>, String> {
  final MoviesRepository repository;

  const GetMoviesByCategoryUseCase(this.repository);

  @override
  Future<Either<Failure, List<MovieEntity>>> call(String params) {
    return repository.getMoviesByCategory(params);
  }
}
