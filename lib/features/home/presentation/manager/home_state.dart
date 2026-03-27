import '../../../../core/error/failure.dart';
import '../../../movies/domain/entities/movie_entity.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<MovieEntity> popularMovies;
  final List<MovieEntity> topRatedMovies;

  HomeLoaded({required this.popularMovies, this.topRatedMovies = const []});
}

class HomeError extends HomeState {
  final String message;
  HomeError(this.message);
}
