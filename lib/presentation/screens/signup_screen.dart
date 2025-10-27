import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../presentation/widgets/styled_card.dart';
import '../../presentation/widgets/custom_text_field.dart';
import '../../logic/bloc/auth_bloc/auth_bloc.dart';
import '../../logic/bloc/auth_bloc/auth_event.dart';
import '../../logic/bloc/auth_bloc/auth_state.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFFff9966), Color(0xFFff5e62)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 60),
                Text('Create Account', style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                StyledCard(
                  child: Column(
                    children: [
                      CustomTextField(controller: nameCtrl, label: 'Full name'),
                      const SizedBox(height: 12),
                      CustomTextField(controller: emailCtrl, label: 'Email', keyboardType: TextInputType.emailAddress),
                      const SizedBox(height: 12),
                      CustomTextField(controller: passCtrl, label: 'Password', obscure: true),
                      const SizedBox(height: 12),
                      CustomTextField(controller: phoneCtrl, label: 'Phone number', keyboardType: TextInputType.phone),
                      const SizedBox(height: 16),
                      BlocConsumer<AuthBloc, AuthState>(
                        listener: (context, state) {
                          if (state is AuthSuccess) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
                            Navigator.pop(context);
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
                                context.read<AuthBloc>().add(SignUpRequested(
                                  name: nameCtrl.text.trim(),
                                  emailAddress: emailCtrl.text.trim(),
                                  password: passCtrl.text.trim(),
                                  phoneNumber: phoneCtrl.text.trim(),
                                ));
                              },
                              child: state is AuthLoading ? const CircularProgressIndicator.adaptive() : const Text('Sign Up'),
                            ),
                          );
                        },
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Already have an account? Login"),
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