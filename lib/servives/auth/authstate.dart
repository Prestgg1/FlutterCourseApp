import 'package:openapi/openapi.dart' as backend;

abstract class AuthState {}

class AuthInitial extends AuthState {}

class Authenticated extends AuthState {
  final String token;
  final backend.User? user;
  Authenticated(this.token, this.user);
}

class Unauthenticated extends AuthState {
  final String? error;
  Unauthenticated({this.error});
}
