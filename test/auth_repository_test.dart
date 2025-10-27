import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:interviewtask/core/network/dio_client.dart';
import 'package:interviewtask/data/models/user_model.dart';
import 'package:interviewtask/data/repositories/auth_repository.dart' hide ApiException;
import 'package:mocktail/mocktail.dart';


// Mocks
class MockDioClient extends Mock implements DioClient {}
class MockDio extends Mock implements Dio {}
class FakeResponse<T> extends Fake implements Response<T> {}

void main() {
  setUpAll(() {
    registerFallbackValue(FakeResponse<Map<String, dynamic>>());
  });

  late MockDioClient mockDioClient;
  late MockDio mockDio;
  late AuthRepository repository;

  setUp(() {
    mockDioClient = MockDioClient();
    mockDio = MockDio();
    when(() => mockDioClient.dio).thenReturn(mockDio);
    repository = AuthRepository(mockDioClient);
  });

  group('AuthRepository.signIn', () {
    test('returns UserModel on 200 response', () async {
      final responseData = {
        'id': '123',
        'email': 'test@example.com',
        'token': 'abc123'
      };

      final response = Response<Map<String, dynamic>>(
        requestOptions: RequestOptions(path: '/signin'),
        data: responseData,
        statusCode: 200,
      );

      when(() => mockDio.post(
        any(),
        data: any(named: 'data'),
        options: any(named: 'options'),
      )).thenAnswer((_) async => response);

      final user = await repository.signIn(email: 'test@example.com', password: 'pass');

      expect(user, isA<UserModel>());
      expect(user.token, equals('abc123'));
      verify(() => mockDio.post(any(), data: any(named: 'data'), options: any(named: 'options'))).called(1);
    });

    test('throws ApiException with server response', () async {
      final dioErrorResponse = Response(
        requestOptions: RequestOptions(path: '/signin'),
        data: {'message': 'Invalid credentials'},
        statusCode: 401,
      );

      final dioException = DioException(
        requestOptions: RequestOptions(path: '/signin'),
        response: dioErrorResponse,
        type: DioExceptionType.badResponse,
      );

      when(() => mockDio.post(any(), data: any(named: 'data'), options: any(named: 'options')))
          .thenThrow(dioException);

      expect(
            () async => await repository.signIn(email: 'x', password: 'y'),
        throwsA(isA<ApiException>().having((e) => e.message, 'message', contains('Invalid credentials'))),
      );
    });

    test('throws ApiException on network error (no response)', () async {
      final dioException = DioException(
        requestOptions: RequestOptions(path: '/signin'),
        message: 'SocketException',
        type: DioExceptionType.connectionError,
      );

      when(() => mockDio.post(any(), data: any(named: 'data'), options: any(named: 'options')))
          .thenThrow(dioException);

      expect(
            () async => await repository.signIn(email: 'x', password: 'y'),
        throwsA(isA<ApiException>()),
      );
    });
  });
}
