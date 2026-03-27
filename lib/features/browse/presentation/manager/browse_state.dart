import '../../../movies/domain/entities/movie_entity.dart';

abstract class BrowseState {}

class BrowseInitial extends BrowseState {}

class BrowseLoading extends BrowseState {}

class BrowseLoaded extends BrowseState {
  final List<MovieEntity> movies;
  final String selectedCategory;

  BrowseLoaded({required this.movies, required this.selectedCategory});
}

class BrowseError extends BrowseState {
  final String message;
  BrowseError(this.message);
}
