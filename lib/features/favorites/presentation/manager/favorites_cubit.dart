import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/favorite_request_entity.dart';
import '../../domain/usecases/add_favorite_usecase.dart';
import '../../domain/usecases/check_favorite_usecase.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final AddFavoriteUseCase addFavoriteUseCase;
  final CheckFavoriteUseCase checkFavoriteUseCase;

  FavoritesCubit({
    required this.addFavoriteUseCase,
    required this.checkFavoriteUseCase,
  }) : super(const FavoritesInitial());

  Future<void> addFavorite(FavoriteRequestEntity request) async {
    emit(const FavoritesLoading());
    final result = await addFavoriteUseCase(request);
    
    result.fold(
      (failure) => emit(FavoritesError(failure.message)),
      (_) => emit(const FavoritesSuccess(isFavorite: true)),
    );
  }

  Future<void> checkIsFavorite(String movieId) async {
    emit(const FavoritesLoading());
    final result = await checkFavoriteUseCase(movieId);
    
    result.fold(
      (failure) => emit(FavoritesError(failure.message)),
      (isFavorite) => emit(FavoritesSuccess(isFavorite: isFavorite)),
    );
  }
}
