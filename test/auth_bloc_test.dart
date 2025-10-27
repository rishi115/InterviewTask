import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:interviewtask/logic/bloc/auth_bloc/auth_bloc.dart';
import 'package:interviewtask/logic/bloc/auth_bloc/auth_event.dart';
import 'package:interviewtask/logic/bloc/auth_bloc/auth_state.dart';
import 'package:interviewtask/data/repositories/auth_repository.dart';
import 'package:interviewtask/data/models/user_model.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository mockRepo;
  late AuthBloc authBloc;

  setUp(() {
    mockRepo = MockAuthRepository();
    authBloc = AuthBloc(mockRepo);
  });

  tearDown(() {
    authBloc.close();
  });

  group('AuthBloc', () {
    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoading, AuthSuccess] when signup succeeds',
      build: () {
        when(() => mockRepo.signUp(
          name: any(named: 'name'),
          emailAddress: any(named: 'emailAddress'),
          password: any(named: 'password'),
          phoneNumber: any(named: 'phoneNumber'),
        )).thenAnswer((_) async => UserModel(message: 'ok'));
        return authBloc;
      },
      act: (bloc) => bloc.add(const SignUpRequested(
          name: 'n', emailAddress: 'e', password: 'p', phoneNumber: 'ph')),
      expect: () => [
        isA<AuthLoading>(),
        isA<AuthSuccess>().having((s) => s.message, 'message', equals('ok')),
      ],
      verify: (_) {
        verify(() => mockRepo.signUp(
          name: any(named: 'name'),
          emailAddress: any(named: 'emailAddress'),
          password: any(named: 'password'),
          phoneNumber: any(named: 'phoneNumber'),
        )).called(1);
      },
    );

    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoading, AuthFailure] when signup fails',
      build: () {
        when(() => mockRepo.signUp(
          name: any(named: 'name'),
          emailAddress: any(named: 'emailAddress'),
          password: any(named: 'password'),
          phoneNumber: any(named: 'phoneNumber'),
        )).thenThrow(ApiException(400, 'Email already exists'));
        return authBloc;
      },
      act: (bloc) => bloc.add(const SignUpRequested(
          name: 'n', emailAddress: 'e', password: 'p', phoneNumber: 'ph')),
      expect: () => [
        isA<AuthLoading>(),
        isA<AuthFailure>()
            .having((s) => s.error, 'error', contains('Email already exists')),
      ],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoading, AuthSuccess] when signin succeeds',
      build: () {
        when(() => mockRepo.signIn(
          email: any(named: 'email'),
          password: any(named: 'password'),
        )).thenAnswer((_) async => UserModel(token: 'tok'));
        return authBloc;
      },
      act: (bloc) => bloc.add(const SignInRequested(email: 'e', password: 'p')),
      expect: () => [
        isA<AuthLoading>(),
        isA<AuthSuccess>()
            .having((s) => s.message, 'message', isNotNull),
      ],
    );
  });
}
