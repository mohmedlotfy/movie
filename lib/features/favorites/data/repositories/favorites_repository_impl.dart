import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/favorite_request_entity.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../datasources/favorites_remote_data_source.dart';
import '../models/favorite_request_model.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesRemoteDataSource remoteDataSource;

  const FavoritesRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, void>> addFavorite(FavoriteRequestEntity request) async {
    try {
      final model = FavoriteRequestModel(
        movieId: request.movieId,
        name: request.name,
        rating: request.rating,
        imageURL: request.imageURL,
        year: request.year,
      );
      await remoteDataSource.addFavorite(model.toJson());
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isFavorite(String movieId) async {
    try {
      final isFav = await remoteDataSource.isFavorite(movieId);
      return Right(isFav);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
