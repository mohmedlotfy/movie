import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/routes/app_router.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _onboardingData = [
    {
      "title": "Find Your Next\nFavorite Movie Here",
      "description": "Get access to a huge library of movies\nto suit all tastes. You will surely like it.",
      "image": "https://yts.bz/assets/images/movies/the_avengers_2012/large-cover.jpg",
      "button": "Explore Now"
    },
    {
      "title": "Discover Movies",
      "description": "Explore a vast collection of movies in all\nqualities and genres. Find your next\nfavorite film with ease.",
      "image": "https://yts.bz/assets/images/movies/avengers_endgame_2019/large-cover.jpg",
      "button": "Next"
    },
    {
      "title": "Explore All Genres",
      "description": "Discover movies from every genre, in all\navailable qualities. Find something new\nand exciting to watch every day.",
      "image": "https://yts.bz/assets/images/movies/oppenheimer_2023/large-cover.jpg",
      "button": "Next"
    },
    {
      "title": "Create Watchlists",
      "description": "Save movies to your watchlist to keep\ntrack of what you want to watch next.\nEnjoy films in various qualities and\ngenres.",
      "image": "https://yts.bz/assets/images/movies/bad_boys_ride_or_die_2024/large-cover.jpg",
      "button": "Next"
    },
    {
      "title": "Rate, Review, and Learn",
      "description": "Share your thoughts on the movies\nyou've watched. Dive deep into film\ndetails and help others discover great\nmovies with your reviews.",
      "image": "https://yts.bz/assets/images/movies/doctor_strange_in_the_multiverse_of_madness_2022/large-cover.jpg",
      "button": "Next"
    },
    {
      "title": "Start Watching Now",
      "description": "Everything is ready. Start your journey\ninto the world of cinema and enjoy\nthe best movies.",
      "image": "https://yts.bz/assets/images/movies/1917_2019/large-cover.jpg",
      "button": "Finish"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              child: Image.network(
                _onboardingData[_currentPage]['image']!,
                key: ValueKey(_currentPage),
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),
          // Dark Gradient
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.9), Colors.transparent, Colors.black.withOpacity(0.4)],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Text(
                  'OnBoarding',
                  style: TextStyle(color: Colors.white54, fontSize: 16),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: _onboardingData.length,
                    onPageChanged: (index) {
                      setState(() => _currentPage = index);
                    },
                    itemBuilder: (context, index) => const SizedBox.shrink(),
                  ),
                ),
                
                // Bottom Content Card
                _buildBottomContainer(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomContainer() {
    final data = _onboardingData[_currentPage];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: const BoxDecoration(
        color: Color(0xFF0F0F0F),
        borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            data['title']!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            data['description']!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 40),
          // Buttons
          if (_currentPage == 0)
            _buildYellowButton(data['button']!, () => _nextPage())
          else
            Column(
              children: [
                _buildYellowButton(data['button']!, () {
                  if (_currentPage == _onboardingData.length - 1) {
                    Navigator.pushReplacementNamed(context, AppRouter.mainWrapper);
                  } else {
                    _nextPage();
                  }
                }),
                const SizedBox(height: 12),
                _buildOutlineButton('Back', () => _prevPage()),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildYellowButton(String text, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.secondaryYellow,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        child: Text(
          text,
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }

  Widget _buildOutlineButton(String text, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.white24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }

  void _nextPage() {
    _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
  }

  void _prevPage() {
    _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
