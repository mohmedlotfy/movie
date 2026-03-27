import 'package:dio/dio.dart';

void main() async {
  final dio = Dio();
  final token = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY3NDFkMGFkODZlM2ZmZmIwM2IzOGEwOCIsImVtYWlsIjoiYW1yMjRAZ21haWwuY29tIiwiaWF0IjoxNzMyMzY4MDQ1fQ.vhf0NBQzj8EE9AinCX3ezu4yz1R8CNpt8xBawnTyMhw';
  
  try {
    print('Testing /movies ...');
    var response = await dio.get(
      'https://route-movie-apis.vercel.app/movies',
      options: Options(headers: {'Authorization': 'Bearer ' + token}),
    );
    print(response.statusCode);
    print(response.data.runtimeType);
    if (response.data is Map) {
      print((response.data as Map).keys);
    }
  } on DioException catch (e) {
    print(e.response?.statusCode);
    print(e.response?.data);
  } catch (e) {
    print(e);
  }
}
