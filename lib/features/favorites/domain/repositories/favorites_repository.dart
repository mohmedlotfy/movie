import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/favorite_request_entity.dart';

abstract class FavoritesRepository {
  Future<Either<Failure, void>> addFavorite(FavoriteRequestEntity request);
  Future<Either<Failure, bool>> isFavorite(String movieId);
}
