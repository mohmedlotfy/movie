import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../manager/home_cubit.dart';
import '../manager/home_state.dart';
import '../widgets/movie_card_widget.dart';
import '../../../movies/domain/entities/movie_entity.dart';
import '../../../../core/routes/app_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.60, initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(child: CircularProgressIndicator(color: AppColors.secondaryYellow));
            } else if (state is HomeError) {
              return Center(child: Text(state.message, style: const TextStyle(color: Colors.white)));
            } else if (state is HomeLoaded) {
              final movies = state.popularMovies;
              if (movies.isEmpty) return const SizedBox.shrink();

              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeroSection(movies),
                    const SizedBox(height: 10),
                    _buildSectionHeader('Action'),
                    const SizedBox(height: 12),
                    _buildHorizontalList(movies),
                    const SizedBox(height: 20),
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

  Widget _buildHeroSection(List<MovieEntity> movies) {
    return SizedBox(
      height: 480,
      child: Stack(
        children: [
          // Raw movie poster background - NO blur
          Positioned.fill(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: Image.network(
                movies[_currentIndex].posterUrl,
                key: ValueKey(_currentIndex),
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                errorBuilder: (_, __, ___) => Container(color: AppColors.background),
              ),
            ),
          ),
          // Dark overlay + gradient fade to background color at the bottom
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 0.3, 0.6, 0.85, 1.0],
                  colors: [
                    Colors.black.withOpacity(0.55),
                    Colors.black.withOpacity(0.40),
                    Colors.black.withOpacity(0.50),
                    Colors.black.withOpacity(0.80),
                    AppColors.background, // seamless transition to background
                  ],
                ),
              ),
            ),
          ),
          // Content on top
          Column(
            children: [
              const SizedBox(height: 16),
              // Available Now - stylish font
              Text(
                'Available Now',
                style: GoogleFonts.playfairDisplay(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 20),

              // Carousel
              SizedBox(
                height: 280,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: movies.length,
                  onPageChanged: (index) {
                    setState(() => _currentIndex = index);
                  },
                  itemBuilder: (context, index) {
                    bool isCenter = index == _currentIndex;
                    return AnimatedScale(
                      scale: isCenter ? 1.0 : 0.82,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      child: GestureDetector(
                        onTap: () => Navigator.pushNamed(
                          context,
                          AppRouter.movieDetails,
                          arguments: movies[index].id,
                        ),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: isCenter
                                ? [BoxShadow(color: Colors.black.withOpacity(0.6), blurRadius: 20, offset: const Offset(0, 10))]
                                : [],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: Stack(
                              children: [
                                Image.network(
                                  movies[index].posterUrl,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                  errorBuilder: (_, __, ___) => Container(color: Colors.grey[800]),
                                ),
                                Positioned(
                                  top: 12,
                                  left: 12,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.75),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          movies[index].rating.toStringAsFixed(1),
                                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                                        ),
                                        const SizedBox(width: 4),
                                        const Icon(Icons.star, color: AppColors.secondaryYellow, size: 14),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),
              // Watch Now - stylish font
              Text(
                'Watch Now',
                style: GoogleFonts.playfairDisplay(
                  color: Colors.white,
                  fontSize: 44,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const Row(
            children: [
              Text('See More', style: TextStyle(color: AppColors.secondaryYellow, fontSize: 14)),
              Icon(Icons.arrow_forward_ios, color: AppColors.secondaryYellow, size: 12),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalList(List<MovieEntity> movies) {
    return SizedBox(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        itemCount: movies.length,
        itemBuilder: (context, index) => MovieCardWidget(movie: movies[index]),
      ),
    );
  }
}
