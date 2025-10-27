import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/dio_client.dart';
import '../../../data/repositories/auth_repository.dart' hide ApiException;
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;
  AuthBloc(this.authRepository) : super(AuthInitial()) {
    on<SignUpRequested>(_onSignUpRequested);
    on<SignInRequested>(_onSignInRequested);
  }

  Future<void> _onSignUpRequested(SignUpRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final res = await authRepository.signUp(
        name: event.name,
        emailAddress: event.emailAddress,
        password: event.password,
        phoneNumber: event.phoneNumber,
      );
      emit(AuthSuccess(res.message ?? "Signup successful"));
    } on ApiException catch (e) {
      emit(AuthFailure(e.message?.toString() ?? "API error"));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onSignInRequested(SignInRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final res = await authRepository.signIn(email: event.email, password: event.password);
      emit(AuthSuccess(res.token ?? "Login successful"));
    } on ApiException catch (e) {
      emit(AuthFailure(e.message?.toString() ?? "API error"));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }
}