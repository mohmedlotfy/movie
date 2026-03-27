import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../movies/domain/repositories/movies_repository.dart';
import 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final MoviesRepository repository;

  SearchCubit({required this.repository}) : super(SearchInitial());

  Future<void> searchMovies(String query) async {
    if (query.isEmpty) {
      emit(SearchInitial());
      return;
    }
    
    emit(SearchLoading());
    final result = await repository.searchMovies(query);
    
    result.fold(
      (failure) => emit(SearchError(failure.message)),
      (movies) => emit(SearchLoaded(movies)),
    );
  }
}
