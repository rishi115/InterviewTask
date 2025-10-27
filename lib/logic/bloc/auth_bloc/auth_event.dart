import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

class SignUpRequested extends AuthEvent {
  final String name;
  final String emailAddress;
  final String password;
  final String phoneNumber;

  const SignUpRequested({
    required this.name,
    required this.emailAddress,
    required this.password,
    required this.phoneNumber,
  });

  @override
  List<Object?> get props => [name, emailAddress, password, phoneNumber];
}

class SignInRequested extends AuthEvent {
  final String email;
  final String password;
  const SignInRequested({required this.email, required this.password});
  @override
  List<Object?> get props => [email, password];
}