import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/favorites_repository.dart';

class CheckFavoriteUseCase implements UseCase<bool, String> {
  final FavoritesRepository repository;

  const CheckFavoriteUseCase(this.repository);

  @override
  Future<Either<Failure, bool>> call(String params) {
    return repository.isFavorite(params);
  }
}
