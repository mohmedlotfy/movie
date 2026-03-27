import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/movie_entity.dart';
import '../repositories/movies_repository.dart';

class GetMovieDetailsUseCase implements UseCase<MovieEntity, String> {
  final MoviesRepository repository;

  const GetMovieDetailsUseCase(this.repository);

  @override
  Future<Either<Failure, MovieEntity>> call(String params) {
    return repository.getMovieDetails(params);
  }
}
