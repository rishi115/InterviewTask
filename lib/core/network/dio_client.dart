import 'package:dio/dio.dart';
import '../constants/api_constants.dart';

class DioClient {
  final Dio dio;
  DioClient({Dio? dioClient}) : dio = dioClient ?? Dio(BaseOptions(
    baseUrl: ApiConstants.baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {
      "AuthKey": ApiConstants.authKey,
      "Authorization": "Bearer ${ApiConstants.authKey}",
      "accept": "application/json",
      "Content-Type": "application/json",
    },
  ));

  Future<Response> post(String path, Map<String, dynamic> data) async {
    try {
      final resp = await dio.post(path, data: data);
      return resp;
    } on DioException catch (e) {
      if (e.response != null) {
        throw ApiException(e.response?.statusCode ?? 500, e.response?.data);
      } else {
        throw ApiException(0, e.message);
      }
    } catch (e) {
      throw ApiException(0, e.toString());
    }
  }
}

class ApiException implements Exception {
  final int code;
  final dynamic message;
  ApiException(this.code, this.message);

  @override
  String toString() => "ApiException(code: $code, message: $message)";
}