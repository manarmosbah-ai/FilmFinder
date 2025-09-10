import 'api_constants.dart';
import 'package:dio/dio.dart';

class DioConfig {
  DioConfig._();

  static final Duration timeOut = const Duration(seconds: 30);

  static Dio getDio() {
    Dio dio = Dio()
      ..options.baseUrl = ApiConstants.baseUrl
      ..options.connectTimeout = timeOut
      ..options.receiveTimeout = timeOut
      ..options.headers = {
        'Authorization':
            ' Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI0YzZlMTMxYzBiYmVmNzUyMjk2MTc2MDA3NzI3YTIzMSIsIm5iZiI6MTc1NzI1NTIyOC42MTYsInN1YiI6IjY4YmQ5NjNjNTc1YTFlZmRiNTliYzI0YSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.tDUGI3OvmDE3XGUQd-mlnORtExOCd-gVvB06A818BNQ',
        'accept': 'application/json',
      }
      ..interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
    return dio;
  }
}
