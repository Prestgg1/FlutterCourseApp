import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:openapi/openapi.dart' as backend;
import 'package:dio/dio.dart';
import 'package:xoacaedemyflutter/servives/api.dart';
import 'package:xoacaedemyflutter/servives/auth/authevent.dart';
import 'package:xoacaedemyflutter/servives/auth/authstate.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final _storage = const FlutterSecureStorage();
  final _api = ApiService().api;

  AuthBloc() : super(AuthInitial()) {
    on<AuthCheck>(_onAuthCheck);
    on<AuthLogin>(_onAuthLogin);
    on<AuthLogout>(_onAuthLogout);
    on<AuthUpdateUserImage>(_onAuthUpdateUserImage);
    on<AuthRegister>(_onAuthRegister);
  }
  _onAuthUpdateUserImage(AuthUpdateUserImage event, Emitter<AuthState> emit) {
    final currentState = state;
    if (currentState is Authenticated && currentState.user != null) {
      final updatedUser = backend.User(
        (b) => b
          ..id = currentState.user!.id
          ..name = currentState.user!.name
          ..email = currentState.user!.email
          ..role = currentState.user!.role
          ..image = event.image,
      );
      emit(Authenticated(currentState.token, updatedUser));
    }
  }

  Future<void> _onAuthCheck(AuthCheck event, Emitter<AuthState> emit) async {
    final currentState = state;

    if (currentState is Authenticated && currentState.user != null) {
      emit(currentState);
      return;
    }

    final token = await _storage.read(key: 'access_token');
    if (token != null) {
      _api.dio.options.headers['Authorization'] = 'Bearer $token';

      try {
        final response = await _api.getProfileApi().profileMe();
        final user = response.data;

        emit(
          Authenticated(
            token,
            backend.User(
              (b) => b
                ..id = user?.data.id
                ..name = user?.data.name
                ..email = user?.data.email
                ..role = user?.data.role,
            ),
          ),
        );
      } catch (e) {
        emit(Unauthenticated(error: "Profil məlumatı alına bilmədi"));
      }
    } else {
      emit(Unauthenticated());
    }
  }

  Future<void> _onAuthLogin(AuthLogin event, Emitter<AuthState> emit) async {
    try {
      final result = await _api.getAuthApi().authLogin(
        loginRequest: backend.LoginRequest(
          (b) => b
            ..email = event.email
            ..password = event.password,
        ),
      );

      if (result.statusCode == 200 && result.data != null) {
        emit(
          Authenticated(
            result.data!.data.token,
            backend.User(
              (b) => b
                ..id = result.data?.data.user.id
                ..name = result.data?.data.user.name
                ..email = result.data?.data.user.email
                ..role = result.data?.data.user.role,
            ),
          ),
        );
      } else {
        emit(Unauthenticated(error: 'Email və ya şifrə yanlışdır'));
      }
    } catch (e) {
      if (e is DioException) {
        final errorData = e.response?.data["message"];
        final message = (errorData != null)
            ? errorData
            : 'Server xətası baş verdi';
        emit(Unauthenticated(error: message));
      } else {
        emit(Unauthenticated(error: 'Naməlum xəta: ${e.toString()}'));
      }
    }
  }

  Future<void> _onAuthRegister(
    AuthRegister event,
    Emitter<AuthState> emit,
  ) async {
    try {
      final result = await _api.getAuthApi().authRegisterStudent(
        registerRequest: backend.RegisterRequest(
          (b) => b
            ..name = event.name
            ..email = event.email,
          /* TODO: Buraya diqqet et */
        ),
      );
      debugPrint(result.toString());
      if (result.statusCode == 200 && result.data != null) {
        await _storage.write(
          key: 'access_token',
          value: result.data!.data.token,
        );
        _api.dio.options.headers['Authorization'] =
            'Bearer ${result.data!.data.token}';

        emit(
          Authenticated(
            result.data!.data.token,
            backend.User(
              (b) => b
                ..id = result.data?.data.user.id
                ..name = result.data?.data.user.name
                ..email = result.data?.data.user.email
                ..role = result.data?.data.user.role,
            ),
          ),
        );
      } else {
        emit(Unauthenticated(error: 'Email və ya şifrə yanlışdır'));
      }
    } catch (e) {
      debugPrint(e.toString());
      if (e is DioException) {
        final errorData = e.response?.data;
        final message = (errorData is Map && errorData['detail'] != null)
            ? errorData['detail']
            : 'Server xətası baş verdi';
        emit(Unauthenticated(error: message));
      } else {
        emit(Unauthenticated(error: 'Naməlum xəta: ${e.toString()}'));
      }
    }
  }

  Future<void> _onAuthLogout(AuthLogout event, Emitter<AuthState> emit) async {
    await _storage.delete(key: 'access_token');
    emit(Unauthenticated());
  }
}
