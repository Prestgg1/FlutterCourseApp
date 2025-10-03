import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';
import 'package:xoacaedemyflutter/layout/mainlayout.dart';
import 'package:xoacaedemyflutter/screens/forget_password.dart';
import 'package:xoacaedemyflutter/screens/home.dart';
import 'package:xoacaedemyflutter/screens/login.dart';
import 'package:xoacaedemyflutter/screens/register.dart';
import 'package:xoacaedemyflutter/screens/registertype.dart';
import 'package:xoacaedemyflutter/servives/auth/authbloc.dart';
import 'package:xoacaedemyflutter/servives/auth/authevent.dart';

void main() {
  final authBloc = AuthBloc()..add(AuthCheck());

  runApp(
    MultiBlocProvider(
      providers: [BlocProvider<AuthBloc>(create: (context) => authBloc)],
      child: ToastificationWrapper(child: const MyApp()),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      initialLocation: "/login",
      routes: [
        ShellRoute(
          builder: (context, state, child) => const HomeLayout(),
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomePage(),
            ),
          ],
        ),
        GoRoute(
          path: '/forget_password',
          builder: (context, state) => const ResetPasswordPage(),
        ),
        GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
        GoRoute(
          path: '/register_type',
          builder: (context, state) => const RegisterTypePage(),
        ),
        GoRoute(
          path: "/register",
          builder: (context, state) => const RegisterPage(),
        ),
      ],
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'ŞafaTapp',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFEDA516),
          surface: const Color(0xFFFCFAF8),
        ),
        fontFamily: 'PlusJakartaSans',
      ),
      routerConfig: router,
    );
  }
}
