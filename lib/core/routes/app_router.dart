import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../di/service_locator.dart';
import '../../features/main/presentation/screens/main_wrapper_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/movie_details/presentation/screens/movie_details_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import '../../features/auth/presentation/screen/login_screen.dart';
import '../../features/auth/presentation/screen/register.screen.dart';
import '../../features/auth/presentation/screen/forget_screen.dart';
import '../../features/auth/presentation/manager/cubit_login/auth_login_cubit.dart';
import '../../features/auth/presentation/manager/cubit_register/auth_register_cubit.dart';
import '../../features/auth/presentation/manager/cubit_google/google_cubit.dart';
import '../../features/auth/presentation/manager/cubit_forget_password/forget_password_cubit.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';

class AppRouter {
  static const String onboarding = '/onboarding';
  static const String mainWrapper = '/';
  static const String movieDetails = '/movie_details';
  static const String editProfile = '/edit_profile';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgetPassword = '/forget_password';
  static const String splash = '/splash';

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
      case login:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => sl<AuthLoginCubit>()),
              BlocProvider(create: (context) => sl<GoogleCubit>()),
            ],
            child: const LoginScreen(),
          ),
        );
      case register:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<AuthRegisterCubit>(),
            child: const RegisterScreen(),
          ),
        );
      case forgetPassword:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<ForgetPasswordCubit>(),
            child: ForgetScreen(),
          ),
        );
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
