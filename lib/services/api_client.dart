import 'package:dio/dio.dart';

class ApiClient {
  // Base configuration for Dio
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 3),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  // Authentication: Login request
  Future<Response?> login(String username, String password) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {
          'username': username,
          'password': password,
        },
      );
      return response;
    } on DioException catch (e) {
      // Log error details for debugging purposes
      print("Dio Login Error: ${e.response?.data ?? e.message}");
      // Return response even if it contains an error to capture status codes
      return e.response;
    } catch (e) {
      print("General Login Error: $e");
      return null;
    }
  }

  // Fetch products with optional category filtering
  Future<Response?> getProducts({String? category}) async {
    try {
      String path;
      // Determine endpoint based on category selection
      if (category == null || category == 'All' || category == 'All Products') {
        path = '/products';
      } else {
        path = '/products/category/$category';
      }

      final response = await _dio.get(path);
      return response;
    } on DioException catch (e) {
      print("Dio Products Error: ${e.message}");
      return e.response;
    } catch (e) {
      print("General Products Error: $e");
      return null;
    }
  }

  // Fetch all available product categories
  Future<Response?> getCategories() async {
    try {
      return await _dio.get('/products/categories');
    } on DioException catch (e) {
      print("Dio Categories Error: ${e.message}");
      return e.response;
    } catch (e) {
      print("General Categories Error: $e");
      return null;
    }
  }
}
