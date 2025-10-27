import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../presentation/widgets/styled_card.dart';
import '../../presentation/widgets/custom_text_field.dart';
import '../../logic/bloc/auth_bloc/auth_bloc.dart';
import '../../logic/bloc/auth_bloc/auth_event.dart';
import '../../logic/bloc/auth_bloc/auth_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF6A11CB), Color(0xFF2575FC)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 60),
                Text('Welcome Back', style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                StyledCard(
                  child: Column(
                    children: [
                      CustomTextField(controller: emailCtrl, label: 'Email', keyboardType: TextInputType.emailAddress),
                      const SizedBox(height: 12),
                      CustomTextField(controller: passCtrl, label: 'Password', obscure: true),
                      const SizedBox(height: 16),
                      BlocConsumer<AuthBloc, AuthState>(
                        listener: (context, state) {
                          if (state is AuthSuccess) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
                            // On success, you might navigate or save token using shared_preferences.
                          } else if (state is AuthFailure) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error)));
                          }
                        },
                        builder: (context, state) {
                          return SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              onPressed: state is AuthLoading ? null : () {
                                final email = emailCtrl.text.trim();
                                final pass = passCtrl.text.trim();
                                context.read<AuthBloc>().add(SignInRequested(email: email, password: pass));
                              },
                              child: state is AuthLoading ? const CircularProgressIndicator.adaptive() : const Text('Login'),
                            ),
                          );
                        },
                      ),
                      TextButton(
                        onPressed: () => Navigator.pushNamed(context, '/signup'),
                        child: const Text("Don't have an account? Sign up"),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}