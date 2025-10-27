import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';
import '../../core/constants/api_constants.dart';
import '../models/user_model.dart';

/// Custom API exception class for uniform error handling
class ApiException implements Exception {
  final int statusCode;
  final String message;
  ApiException(this.statusCode, this.message);

  @override
  String toString() => 'ApiException($statusCode): $message';
}

class AuthRepository {
  final DioClient dioClient;

  AuthRepository(this.dioClient);

  /// ----------------------------
  /// SIGN UP
  /// ----------------------------
  Future<UserModel> signUp({
    required String name,
    required String emailAddress,
    required String password,
    required String phoneNumber,
  }) async {
    try {
      final response = await dioClient.dio.post(
        ApiConstants.signup,
        data: {
          "name": name.trim(),
          "emailAddress": emailAddress.trim(),
          "password": password.trim(),
          "phoneNumber": phoneNumber.trim(),
        },
        options: Options(
          headers: {"Content-Type": "application/json"},
          receiveTimeout: const Duration(seconds: 10),
          sendTimeout: const Duration(seconds: 10),
        ),
      );

      _logSuccess("Signup", response);

      // Ensure valid response before parsing
      if (response.statusCode == 200 || response.statusCode == 201) {
        return UserModel.fromGeneric(response.data);
      } else {
        throw ApiException(
          response.statusCode ?? 500,
          response.data?['message'] ?? 'Unexpected server error',
        );
      }
    } on DioException catch (e) {
      _handleDioError(e, "Signup");
      rethrow;
    } catch (e) {
      _handleUnexpectedError(e, "Signup");
      rethrow;
    }
  }

  /// ----------------------------
  /// SIGN IN
  /// ----------------------------
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await dioClient.dio.post(
        ApiConstants.signin,
        data: {
          "email": email.trim(),
          "password": password.trim(),
        },
        options: Options(
          headers: {"Content-Type": "application/json"},
          receiveTimeout: const Duration(seconds: 10),
          sendTimeout: const Duration(seconds: 10),
        ),
      );

      _logSuccess("Signin", response);

      if (response.statusCode == 200) {
        return UserModel.fromSignin(response.data);
      } else {
        throw ApiException(
          response.statusCode ?? 500,
          response.data?['message'] ?? 'Unexpected server error',
        );
      }
    } on DioException catch (e) {
      _handleDioError(e, "Signin");
      rethrow;
    } catch (e) {
      _handleUnexpectedError(e, "Signin");
      rethrow;
    }
  }

  /// ----------------------------
  /// PRIVATE HELPERS
  /// ----------------------------

  void _logSuccess(String action, Response response) {
    print("✅ [$action] Success:");
    print("  URL: ${response.realUri}");
    print("  Status: ${response.statusCode}");
    print("  Data: ${response.data}");
  }

  void _handleDioError(DioException e, String action) {
    print("❌ [$action] Dio Error:");
    print("  Type: ${e.type}");
    print("  Message: ${e.message}");
    if (e.response != null) {
      print("  Status: ${e.response?.statusCode}");
      print("  Data: ${e.response?.data}");
      throw ApiException(
        e.response?.statusCode ?? 500,
        e.response?.data?['message'] ??
            e.message ??
            'An error occurred while communicating with the server.',
      );
    } else {
      throw ApiException(500, e.message ?? 'No response from server.');
    }
  }

  void _handleUnexpectedError(Object e, String action) {
    print("⚠️ [$action] Unexpected Error: $e");
    throw ApiException(500, e.toString());
  }
}
