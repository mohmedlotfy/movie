import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_state.dart';
import '../../../movies/domain/repositories/movies_repository.dart';
import '../../../movies/domain/entities/movie_entity.dart';

class HomeCubit extends Cubit<HomeState> {
  final MoviesRepository repository;

  HomeCubit({required this.repository}) : super(HomeInitial());

  Future<void> fetchHomeData() async {
    emit(HomeLoading());
    
    final popularResult = await repository.getPopularMovies();
    
    popularResult.fold(
      (failure) => emit(HomeError(failure.message)),
      (movies) async {
        if (movies.isEmpty) {
          emit(HomeLoaded(popularMovies: [], topRatedMovies: []));
          return;
        }

        // Fetch full details for the top movie to show detailed Hero etc on Home
        final topMovieId = movies.first.id;
        final detailsResult = await repository.getMovieDetails(topMovieId);
        
        detailsResult.fold(
          (failure) => emit(HomeLoaded(popularMovies: movies, topRatedMovies: movies)),
          (detailedMovie) {
            // Replace first movie with the detailed one
            final updatedMovies = List<MovieEntity>.from(movies);
            updatedMovies[0] = detailedMovie;
            emit(HomeLoaded(popularMovies: updatedMovies, topRatedMovies: updatedMovies));
          },
        );
      },
    );
  }
}

