import 'package:dio/dio.dart';
import '../storage/secure_storage.dart';

class ApiClient {
  final Dio _dio;
  final SecureStorage _storage;

  ApiClient(this._storage) : _dio = Dio(BaseOptions(
    baseUrl: const String.fromEnvironment('API_BASE_URL', defaultValue: 'http://10.0.2.2:5000'),
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    responseType: ResponseType.json,
  )) {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _storage.getAccessToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (DioException e, handler) async {
        if (e.response?.statusCode == 401) {
          final refreshed = await _refreshToken();
          if (refreshed) {
            final opts = e.requestOptions;
            final token = await _storage.getAccessToken();
            opts.headers['Authorization'] = 'Bearer $token';
            final cloneReq = await _dio.request(opts.path, options: Options(method: opts.method, headers: opts.headers), data: opts.data, queryParameters: opts.queryParameters);
            return handler.resolve(cloneReq);
          }
        }
        return handler.next(e);
      }
    ));
  }

  Dio get dio => _dio;

  Future<bool> _refreshToken() async {
    try {
      final refreshToken = await _storage.getRefreshToken();
      if (refreshToken == null) return false;
      
      final response = await Dio(BaseOptions(baseUrl: _dio.options.baseUrl)).post(
        '/api/v1/auth/refresh-token',
        data: {'refreshToken': refreshToken},
      );
      
      if (response.data['success'] == true) {
        await _storage.saveTokens(
          accessToken: response.data['data']['accessToken'],
          refreshToken: response.data['data']['refreshToken'],
        );
        return true;
      }
      return false;
    } catch (_) {
      await _storage.clearTokens();
      return false;
    }
  }
}
