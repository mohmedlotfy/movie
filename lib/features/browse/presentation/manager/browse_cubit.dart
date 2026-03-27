import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../movies/domain/repositories/movies_repository.dart';
import 'browse_state.dart';

class BrowseCubit extends Cubit<BrowseState> {
  final MoviesRepository repository;

  BrowseCubit({required this.repository}) : super(BrowseInitial());

  Future<void> loadCategory(String category) async {
    emit(BrowseLoading());
    final result = await repository.getMoviesByCategory(category);
    
    result.fold(
      (failure) => emit(BrowseError(failure.message)),
      (movies) => emit(BrowseLoaded(movies: movies, selectedCategory: category)),
    );
  }
}
