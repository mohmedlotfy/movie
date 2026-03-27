import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../movies/domain/repositories/movies_repository.dart';
import 'movie_details_state.dart';

class MovieDetailsCubit extends Cubit<MovieDetailsState> {
  final MoviesRepository repository;

  MovieDetailsCubit(this.repository) : super(MovieDetailsInitial());

  Future<void> fetchMovieDetails(String id) async {
    emit(MovieDetailsLoading());
    
    final result = await repository.getMovieDetails(id);
    final similarResult = await repository.getSimilarMovies(id);

    result.fold(
      (failure) => emit(MovieDetailsError(failure.message)),
      (movie) {
        similarResult.fold(
          (failure) => emit(MovieDetailsLoaded(movie: movie, similarMovies: const [])),
          (similar) => emit(MovieDetailsLoaded(movie: movie, similarMovies: similar)),
        );
      },
    );
  }
}
