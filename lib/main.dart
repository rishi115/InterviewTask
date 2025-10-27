import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/constants/api_constants.dart';
import 'core/network/dio_client.dart';
import 'data/repositories/auth_repository.dart';
import 'logic/bloc/auth_bloc/auth_bloc.dart';
import 'presentation/screens/login_screen.dart';
import 'presentation/screens/signup_screen.dart';

void main() {
  final dioClient = DioClient();
  final authRepo = AuthRepository(dioClient);
  runApp(MyApp(authRepository: authRepo));
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;
  const MyApp({super.key, required this.authRepository});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: authRepository,
      child: BlocProvider(
        create: (_) => AuthBloc(authRepository),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Interview Task',
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          ),
          initialRoute: '/login',
          routes: {
            '/login': (_) => const LoginScreen(),
            '/signup': (_) => const SignUpScreen(),
          },
        ),
      ),
    );
  }
}