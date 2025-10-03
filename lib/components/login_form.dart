import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';
import 'package:go_router/go_router.dart';
import 'package:xoacaedemyflutter/servives/auth/authbloc.dart';
import 'package:xoacaedemyflutter/servives/auth/authevent.dart';
import 'package:xoacaedemyflutter/servives/auth/authstate.dart';

// ✅ LoginForm (Stateful with red border on validation error)
class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool obscurePassword = true;
  bool isLoading = false;

  void handleLogin() async {
    if (_formKey.currentState!.validate()) {
      setState(() => isLoading = true);

      context.read<AuthBloc>().add(
        AuthLogin(emailController.text, passwordController.text),
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  OutlineInputBorder _inputBorder(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: BorderSide(color: color, width: 2),
  );

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is Authenticated) {
          toastification.show(
            context: context,
            title: Text('Xoş gəldiniz'),
            type: ToastificationType.success,
            autoCloseDuration: const Duration(seconds: 2),
          );
          context.go('/');
        } else if (state is Unauthenticated && state.error != null) {
          toastification.show(
            context: context,
            title: Text(state.error!),
            type: ToastificationType.error,
            autoCloseDuration: const Duration(seconds: 5),
          );
        }

        setState(() {
          isLoading = state is AuthInitial || state is Authenticated
              ? false
              : state is Unauthenticated
              ? false
              : isLoading;
        });
      },
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            // Email
            TextFormField(
              controller: emailController,
              decoration: InputDecoration(
                hintText: "E-posta",
                filled: true,
                fillColor: const Color(0xFFF3EFE7),
                prefixIcon: const Icon(Icons.mail, color: Color(0xFF997E4D)),
                border: _inputBorder(Colors.transparent),
                enabledBorder: _inputBorder(Colors.transparent),
                focusedBorder: _inputBorder(const Color(0xFFE9A11C)),
                errorBorder: _inputBorder(Colors.red),
                focusedErrorBorder: _inputBorder(Colors.red),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) return "Email daxil edin";
                if (!RegExp(
                  r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                ).hasMatch(value)) {
                  return "Düzgün email daxil edin";
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            // Password
            TextFormField(
              controller: passwordController,
              obscureText: obscurePassword,
              decoration: InputDecoration(
                hintText: "Şifre",
                filled: true,
                fillColor: const Color(0xFFF3EFE7),
                prefixIcon: const Icon(Icons.lock, color: Color(0xFF997E4D)),
                suffixIcon: IconButton(
                  icon: Icon(
                    obscurePassword ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      obscurePassword = !obscurePassword;
                    });
                  },
                ),
                border: _inputBorder(Colors.transparent),
                enabledBorder: _inputBorder(Colors.transparent),
                focusedBorder: _inputBorder(const Color(0xFFE9A11C)),
                errorBorder: _inputBorder(Colors.red),
                focusedErrorBorder: _inputBorder(Colors.red),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) return "Şifrə daxil edin";
                if (value.length < 6) return "Şifrə minimum 6 simvol olmalıdır";
                return null;
              },
            ),
            const SizedBox(height: 8),
            // Forgot password
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  context.push('/forget_password');
                },
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFFE9A11C),
                  textStyle: const TextStyle(fontSize: 14),
                ),
                child: const Text("Şifremi Unuttum"),
              ),
            ),
            const SizedBox(height: 16),
            // Login button
            ElevatedButton(
              onPressed: isLoading ? null : handleLogin,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE9A11C),
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text("Giriş Yap"),
            ),
            const SizedBox(height: 24),
            // Divider
            Row(
              children: [
                Expanded(
                  child: Divider(color: Colors.grey.shade300, thickness: 1),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    "Veya",
                    style: TextStyle(color: Color(0xFF997E4D), fontSize: 14),
                  ),
                ),
                Expanded(
                  child: Divider(color: Colors.grey.shade300, thickness: 1),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Google login
            OutlinedButton.icon(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF1B160E),
                backgroundColor: Colors.white,
                side: const BorderSide(color: Color(0xFFD1D5DB)),
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.g_mobiledata),
              label: const Text("Google ile Giriş Yap"),
            ),
          ],
        ),
      ),
    );
  }
}
