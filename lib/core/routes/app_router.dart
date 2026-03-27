import 'package:flutter/material.dart';
import '../../features/main/presentation/screens/main_wrapper_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/movie_details/presentation/screens/movie_details_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';

class AppRouter {
  static const String onboarding = '/onboarding';
  static const String mainWrapper = '/';
  static const String movieDetails = '/movie_details';
  static const String editProfile = '/edit_profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case mainWrapper:
        return MaterialPageRoute(builder: (_) => const MainWrapperScreen());
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case movieDetails:
        final movieId = settings.arguments as String?;
        return MaterialPageRoute(builder: (_) => MovieDetailsScreen(movieId: movieId));
      case editProfile:
        return MaterialPageRoute(builder: (_) => const EditProfileScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
