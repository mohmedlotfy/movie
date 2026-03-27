import 'package:dio/dio.dart';
import '../../../../core/network/api_constants.dart';

abstract class FavoritesRemoteDataSource {
  Future<void> addFavorite(Map<String, dynamic> body);
  Future<bool> isFavorite(String movieId);
}

class FavoritesRemoteDataSourceImpl implements FavoritesRemoteDataSource {
  final Dio dio;

  const FavoritesRemoteDataSourceImpl(this.dio);

  @override
  Future<void> addFavorite(Map<String, dynamic> body) async {
    final response = await dio.post(
      '${ApiConstants.routeBaseUrl}${ApiConstants.addFavorite}',
      data: body,
      options: Options(
        headers: {
          'Authorization': 'Bearer ${ApiConstants.routeAuthToken}',
        },
      ),
    );
    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception(response.data['message'] ?? 'Failed to add favorite');
    }
  }

  @override
  Future<bool> isFavorite(String movieId) async {
    final response = await dio.get(
      '${ApiConstants.routeBaseUrl}${ApiConstants.isFavorite}/$movieId',
      options: Options(
        headers: {
          'Authorization': 'Bearer ${ApiConstants.routeAuthToken}',
        },
      ),
    );
    if (response.statusCode == 200) {
      return response.data['data'] as bool? ?? false;
    } else {
      throw Exception(response.data['message'] ?? 'Failed to check favorite status');
    }
  }
}
