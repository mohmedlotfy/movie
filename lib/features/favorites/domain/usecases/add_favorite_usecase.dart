import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/favorite_request_entity.dart';
import '../repositories/favorites_repository.dart';

class AddFavoriteUseCase implements UseCase<void, FavoriteRequestEntity> {
  final FavoritesRepository repository;

  const AddFavoriteUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(FavoriteRequestEntity params) {
    return repository.addFavorite(params);
  }
}
