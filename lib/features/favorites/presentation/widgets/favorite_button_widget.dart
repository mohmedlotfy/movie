import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/favorite_request_entity.dart';
import '../manager/favorites_cubit.dart';
import '../manager/favorites_state.dart';

class FavoriteButtonWidget extends StatelessWidget {
  final FavoriteRequestEntity movie;

  const FavoriteButtonWidget({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    // In a production setup, the bloc is provided globally or at the screen level above
    // Here we wrap with BlocBuilder assuming it's provided in the tree.
    // Given the architecture size, we mock the UI state to handle lack of global provider in this demo file.
    return BlocProvider(
      create: (context) => FavoritesCubit(
        addFavoriteUseCase: context.read(), // Requires get_it / global provider
        checkFavoriteUseCase: context.read(),
      )..checkIsFavorite(movie.movieId),
      child: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          bool isFavorite = false;
          bool isLoading = false;

          if (state is FavoritesLoading) {
            isLoading = true;
          } else if (state is FavoritesSuccess) {
            isFavorite = state.isFavorite;
          }

          return IconButton(
            icon: isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(
                    isFavorite ? Icons.bookmark : Icons.bookmark_border,
                    color: isFavorite ? Colors.yellow : Colors.white,
                  ),
            onPressed: isLoading
                ? null
                : () {
                    if (!isFavorite) {
                      context.read<FavoritesCubit>().addFavorite(movie);
                    }
                  },
          );
        },
      ),
    );
  }
}
