import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../movies/domain/entities/movie_entity.dart';
import '../manager/movie_details_cubit.dart';
import '../manager/movie_details_state.dart';
import '../../../../core/di/service_locator.dart';

class MovieDetailsScreen extends StatelessWidget {
  final String? movieId;

  const MovieDetailsScreen({super.key, this.movieId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MovieDetailsCubit>()..fetchMovieDetails(movieId ?? '1'),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: BlocBuilder<MovieDetailsCubit, MovieDetailsState>(
          builder: (context, state) {
            if (state is MovieDetailsLoading) {
              return const Center(child: CircularProgressIndicator(color: AppColors.secondaryYellow));
            } else if (state is MovieDetailsError) {
              return Center(child: Text(state.message, style: const TextStyle(color: Colors.white)));
            } else if (state is MovieDetailsLoaded) {
              final movie = state.movie;
              final similar = state.similarMovies;

              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Hero Section
                    _buildHeroSection(context, movie),
                    
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 15),
                          _buildWatchButton(),
                          const SizedBox(height: 20),
                          _buildStatsRow(movie),
                          const SizedBox(height: 30),
                          
                          _buildSectionTitle('Screen Shots'),
                          const SizedBox(height: 15),
                          _buildScreenshotsList(movie.screenshots),
                          
                          const SizedBox(height: 30),
                          _buildSectionTitle('Similar'),
                          const SizedBox(height: 15),
                          _buildSimilarGrid(similar),
                          
                          const SizedBox(height: 30),
                          _buildSectionTitle('Summary'),
                          const SizedBox(height: 10),
                          Text(
                            movie.description,
                            style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.5),
                          ),
                          
                          const SizedBox(height: 30),
                          _buildSectionTitle('Cast'),
                          const SizedBox(height: 15),
                          _buildCastList(movie.cast),
                          
                          const SizedBox(height: 30),
                          _buildSectionTitle('Genres'),
                          const SizedBox(height: 15),
                          _buildGenresFlow(movie.categories),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context, MovieEntity movie) {
    return Stack(
      children: [
        Container(
          height: 450,
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(movie.posterUrl),
              fit: BoxFit.cover,
            ),
          ),
        ),
        // Gradient overlay
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.background,
                  Colors.transparent,
                  Colors.black.withOpacity(0.3),
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),
        ),
        // Play Button in center
        const Positioned.fill(
          child: Center(
            child: Icon(
              Icons.play_circle_fill,
              color: AppColors.secondaryYellow,
              size: 85,
            ),
          ),
        ),
        // Icons
        Positioned(
          top: 45,
          left: 15,
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 24),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        Positioned(
          top: 45,
          right: 15,
          child: IconButton(
            icon: const Icon(Icons.bookmark, color: Colors.white, size: 28),
            onPressed: () {},
          ),
        ),
        // Title and Year info
        Positioned(
          bottom: 20,
          left: 0,
          right: 0,
          child: Column(
            children: [
              Text(
                movie.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                movie.releaseYear,
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWatchButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryRed,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: const Text(
          'Watch',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildStatsRow(MovieEntity movie) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatCard(Icons.favorite, movie.likes.toString()),
        _buildStatCard(Icons.access_time_filled, movie.duration),
        _buildStatCard(Icons.star, movie.rating.toString()),
      ],
    );
  }

  Widget _buildStatCard(IconData icon, String value) {
    return Container(
      width: 105,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.secondaryYellow, size: 20),
          const SizedBox(width: 8),
          Text(
            value,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildScreenshotsList(List<String> screenshots) {
    if (screenshots.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: screenshots.length,
        itemBuilder: (context, index) {
          return Container(
            width: 220,
            margin: const EdgeInsets.only(right: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              image: DecorationImage(
                image: NetworkImage(screenshots[index]),
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSimilarGrid(List<MovieEntity> similar) {
    if (similar.isEmpty) return const SizedBox.shrink();
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 15,
        crossAxisSpacing: 15,
        childAspectRatio: 0.65,
      ),
      itemCount: similar.length.clamp(0, 4),
      itemBuilder: (context, index) {
        final movie = similar[index];
        return ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              Image.network(movie.posterUrl, fit: BoxFit.cover, width: double.infinity, height: double.infinity),
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(8)),
                  child: Row(
                    children: [
                      Text(movie.rating.toString(), style: const TextStyle(color: Colors.white, fontSize: 11)),
                      const Icon(Icons.star, color: AppColors.secondaryYellow, size: 12),
                    ],
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Widget _buildCastList(List<CastEntity> cast) {
    if (cast.isEmpty) return const SizedBox.shrink();
    return Column(
      children: cast.map((actor) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundImage: actor.imageUrl != null ? NetworkImage(actor.imageUrl!) : null,
                backgroundColor: Colors.grey,
                child: actor.imageUrl == null ? const Icon(Icons.person, color: Colors.white) : null,
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Name : ${actor.name}',
                      style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Character : ${actor.character}',
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildGenresFlow(List<String> genres) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: genres.map((genre) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF262626),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(genre, style: const TextStyle(color: Colors.white70)),
        );
      }).toList(),
    );
  }
}
