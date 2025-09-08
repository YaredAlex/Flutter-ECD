import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData;

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;

  late Dio _dio;
  late CookieJar _cookieJar;

  ApiService._internal() {
    BaseOptions options = BaseOptions(
      baseUrl: "http://10.0.2.2:8000/api",
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
    );

    _dio = Dio(options);

    // Add interceptors (for cookies, logging, error handling)
    _cookieJar = CookieJar();
    _dio.interceptors.add(CookieManager(_cookieJar));
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Attach session cookies automatically
          return handler.next(options);
        },
        onResponse: (response, handler) {
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          // Handle Dio errors globally
          final errorMessage = _handleDioError(e);
          print("API Error: $errorMessage");
          return handler.next(e);
        },
      ),
    );
  }

  Dio get client => _dio;

  /// Example GET request
  Future<dynamic> get(String endpoint, {Map<String, dynamic>? params}) async {
    try {
      final response = await _dio.get(endpoint, queryParameters: params);
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  /// Example POST request
  Future<dynamic> post(String endpoint, {dynamic data}) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: data,
        options: _detectContentType(data),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  /// PUT request
  Future<dynamic> put(String endpoint, {dynamic data}) async {
    try {
      final response = await _dio.put(
        endpoint,
        data: data,
        options: _detectContentType(data),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  /// PATCH request
  Future<dynamic> patch(String endpoint, {dynamic data}) async {
    try {
      final response = await _dio.patch(
        endpoint,
        data: data,
        options: _detectContentType(data),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  /// DELETE request
  Future<dynamic> delete(String endpoint, {dynamic data}) async {
    try {
      final response = await _dio.delete(
        endpoint,
        data: data,
        options: _detectContentType(data),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  Options _detectContentType(dynamic data) {
    if (data is FormData) {
      return Options(headers: {"Content-Type": "multipart/form-data"});
    }
    return Options(headers: {"Content-Type": "application/json"});
  }

  /// Handle different types of errors
  String _handleDioError(DioException error) {
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout) {
      return "Connection timeout. Please try again.";
    } else if (error.type == DioExceptionType.connectionError) {
      return "No Internet connection.";
    } else if (error.response != null) {
      if (error.response?.statusCode == 500) {
        return "Server error. Please try again later.";
      } else if (error.response?.statusCode == 401) {
        return "Unauthorized. Please login again.";
      } else if (error.response?.statusCode == 403) {
        return "Not enought permission to access.";
      } else if (error.response?.statusCode == 404) {
        return "Resource Not found";
      } else {
        // debugPrint("${error.response}");
        return error.response?.data["exception"].split(":")[1] ??
            "Something went wrong. (${error.response?.statusCode})";
      }
    }
    debugPrint.printError(info: "$error");
    return "Unexpected error occurred.";
  }
}
