abstract class FavoritesState {
  const FavoritesState();
}

class FavoritesInitial extends FavoritesState {
  const FavoritesInitial();
}

class FavoritesLoading extends FavoritesState {
  const FavoritesLoading();
}

class FavoritesSuccess extends FavoritesState {
  final bool isFavorite;
  const FavoritesSuccess({required this.isFavorite});
}

class FavoritesError extends FavoritesState {
  final String message;
  const FavoritesError(this.message);
}
