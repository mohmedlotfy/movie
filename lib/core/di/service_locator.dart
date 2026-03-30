import 'package:get_it/get_it.dart';
import '../network/api_client.dart';
import '../services/firebase/auth_services.dart';

// Feature: Auth
import '../../features/auth/presentation/manager/cubit_login/auth_login_cubit.dart';
import '../../features/auth/presentation/manager/cubit_register/auth_register_cubit.dart';
import '../../features/auth/presentation/manager/cubit_google/google_cubit.dart';
import '../../features/auth/presentation/manager/cubit_forget_password/forget_password_cubit.dart';

// Feature: Movies
import '../../features/movies/data/datasources/movies_remote_data_source.dart';
import '../../features/movies/data/repositories/movies_repository_impl.dart';
import '../../features/movies/domain/repositories/movies_repository.dart';

import '../../features/movies/domain/usecases/get_popular_movies_usecase.dart';
import '../../features/movies/domain/usecases/get_movies_by_category_usecase.dart';
import '../../features/movies/domain/usecases/search_movies_usecase.dart';
import '../../features/movies/domain/usecases/get_movie_details_usecase.dart';

import '../../features/home/presentation/manager/home_cubit.dart';
import '../../features/browse/presentation/manager/browse_cubit.dart';
import '../../features/search/presentation/manager/search_cubit.dart';
import '../../features/movie_details/presentation/manager/movie_details_cubit.dart';

final sl = GetIt.instance;

Future<void> initServiceLocator() async {
  // Core
  sl.registerLazySingleton<ApiClient>(() => ApiClient());
  sl.registerLazySingleton<AuthServices>(() => AuthServices());

  // Features - Auth
  sl.registerFactory(() => AuthLoginCubit(sl()));
  sl.registerFactory(() => AuthRegisterCubit(sl()));
  sl.registerFactory(() => GoogleCubit(sl()));
  sl.registerFactory(() => ForgetPasswordCubit(sl()));

  // Features - Movies
  // Data sources
  sl.registerLazySingleton<MoviesRemoteDataSource>(
    () => MoviesRemoteDataSourceImpl(apiClient: sl()),
  );

  // Repositories
  sl.registerLazySingleton<MoviesRepository>(
    () => MoviesRepositoryImpl(sl()),
  );

  // UseCases
  sl.registerLazySingleton(() => GetPopularMoviesUseCase(sl()));
  sl.registerLazySingleton(() => GetMoviesByCategoryUseCase(sl()));
  sl.registerLazySingleton(() => SearchMoviesUseCase(sl()));
  sl.registerLazySingleton(() => GetMovieDetailsUseCase(sl()));

  // Cubits
  sl.registerFactory(() => HomeCubit(repository: sl()));
  sl.registerFactory(() => BrowseCubit(repository: sl()));
  sl.registerFactory(() => SearchCubit(repository: sl()));
  sl.registerFactory(() => MovieDetailsCubit(sl()));
}
