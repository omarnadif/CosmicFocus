import 'package:flutter_riverpod/legacy.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../constants/app_strings.dart';

enum AuthStatus { idle, loading, authenticated, error }

class AppAuthState {
  final AuthStatus status;
  final Session? session;
  final String? message;

  const AppAuthState({
    required this.status,
    this.session,
    this.message,
  });

  const AppAuthState.idle() : this(status: AuthStatus.idle);
  const AppAuthState.loading() : this(status: AuthStatus.loading);
  AppAuthState.authenticated(Session s)
      : this(status: AuthStatus.authenticated, session: s);
  AppAuthState.error(String msg)
      : this(status: AuthStatus.error, message: msg);
}

class AuthNotifier extends StateNotifier<AppAuthState> {
  AuthNotifier() : super(const AppAuthState.idle());

  SupabaseClient get _sb => Supabase.instance.client;

  Future<void> login(String email, String password) async {
    try {
      state = const AppAuthState.loading();
      final res = await _sb.auth.signInWithPassword(email: email, password: password);
      final session = res.session;
      if (session == null) {
        state = AppAuthState.error(AppStrings.errorGeneric);
        return;
      }
      state = AppAuthState.authenticated(session);
    } on AuthException catch (e) {
      state = AppAuthState.error(e.message.isNotEmpty ? e.message : AppStrings.errorGeneric);
    } catch (_) {
      state = AppAuthState.error(AppStrings.errorAuth);
    }
  }

  Future<void> register(String name, String email, String password) async {
    try {
      state = const AppAuthState.loading();
      final res = await _sb.auth.signUp(
        email: email,
        password: password,
        data: {'name': name},
      );
      final session = res.session;
      if (session != null) {
        state = AppAuthState.authenticated(session);
      } else {
        state = const AppAuthState.idle();
      }
    } on AuthException catch (e) {
      state = AppAuthState.error(e.message.isNotEmpty ? e.message : AppStrings.errorGeneric);
    } catch (_) {
      state = AppAuthState.error(AppStrings.errorGeneric);
    }
  }

  Future<void> logout() async {
    try {
      state = const AppAuthState.loading();
      await _sb.auth.signOut();
      state = const AppAuthState.idle();
    } on AuthException catch (e) {
      state = AppAuthState.error(e.message.isNotEmpty ? e.message : AppStrings.errorGeneric);
    } catch (_) {
      state = AppAuthState.error(AppStrings.errorGeneric);
    }
  }

  Future<void> resetPassword(String email) async {
    try {
      state = const AppAuthState.loading();
      await _sb.auth.resetPasswordForEmail(email);
      state = const AppAuthState.idle();
    } on AuthException catch (e) {
      state = AppAuthState.error(e.message.isNotEmpty ? e.message : AppStrings.errorGeneric);
    } catch (_) {
      state = AppAuthState.error(AppStrings.errorGeneric);
    }
  }
}

final authNotifierProvider =
StateNotifierProvider<AuthNotifier, AppAuthState>((ref) => AuthNotifier());
