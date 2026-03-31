import 'package:dio/dio.dart';

class ApiClient {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com'));

  // Login
  Future<Response?> login(String username, String password) async {
    try {
      return await _dio.post(
        '/auth/login',
        data: {'username': username, 'password': password},
      );
    } on DioException catch (e) {
      return e.response;
    } catch (e) {
      return null;
    }
  }

  // Get Products
  Future<Response?> getProducts() async {
    try {
      return await _dio.get('/products');
    } on DioException catch (e) {
      return e.response;
    } catch (e) {
      return null;
    }
  }
}
