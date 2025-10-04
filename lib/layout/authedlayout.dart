import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:xoacaedemyflutter/servives/auth/authbloc.dart';
import 'package:xoacaedemyflutter/servives/auth/authstate.dart';

class AuthedLayout extends StatefulWidget {
  final Widget child;

  const AuthedLayout({super.key, required this.child});

  @override
  State<AuthedLayout> createState() => _AuthedLayoutState();
}

class _AuthedLayoutState extends State<AuthedLayout> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is Authenticated) {
          return widget.child;
        } else if (state is Unauthenticated) {
          return const _NotLoggedInScreen();
        } else {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFFEDA516)),
          );
        }
      },
    );
  }
}

class _NotLoggedInScreen extends StatelessWidget {
  const _NotLoggedInScreen();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFCF9F4),
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 📱 Illustration (emoji style)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 15,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.lock_outline_rounded,
                    size: 60,
                    color: Color(0xFFEDA516),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  "Daxil olmanız lazımdır 🔒",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1C1C1C),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Bu səhifəni görmək üçün hesabınıza daxil olun. İstədiyiniz zaman xoş gəlmisiniz!",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    color: Colors.grey.shade700,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      context.go('/login');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFEDA516),
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 3,
                    ),
                    child: Text(
                      "Daxil ol",
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                TextButton(
                  onPressed: () {
                    context.go('/register');
                  },
                  child: Text(
                    "Hesabınız yoxdur? Qeydiyyatdan keçin",
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF1C1C1C),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
