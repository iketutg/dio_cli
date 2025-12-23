import 'package:dio/dio.dart';
import 'package:dio_cli/core/interceptors/logging_interceptor.dart';

class DioClient {
  Dio create() {
    // Implementation for creating and configuring Dio client
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://www.bayardong.id/globalinstitute/api',
        connectTimeout: const Duration(milliseconds: 5000),
        receiveTimeout: const Duration(milliseconds: 30000),
        headers: {'Content-Type': 'application/json', 'Authorization': 'Bearer SUPER_SECRET_TOKEN'},
      ),
    );
    dio.interceptors.add(LoggingInterceptor());
    return dio;
  }

  // Dio client implementation
}
