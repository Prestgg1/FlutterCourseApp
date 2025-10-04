import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:xoacaedemyflutter/components/login_form.dart';

// ✅ Login Page (UI only)
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      children: [
                        const SizedBox(height: 48),
                        // Header
                        Column(
                          children: [
                            Container(
                              width: 64,
                              height: 64,
                              decoration: const BoxDecoration(
                                color: Color(0xFFE9A11C),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.book,
                                color: Colors.white,
                                size: 32,
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              "XoAcademy-ə Xoş Gəlmisiniz",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1B160E),
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "Daxil olaraq öyrənməyə davam edin.",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFF997E4D),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 48),
                        const LoginForm(),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "Hesabınız yoxdur?",
                                style: TextStyle(
                                  color: Color(0xFF997E4D),
                                  fontSize: 14,
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  context.go('/register_type');
                                },
                                style: TextButton.styleFrom(
                                  foregroundColor: const Color(0xFFE9A11C),
                                  textStyle: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                child: const Text("Qeydiyyatdan keçin"),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
