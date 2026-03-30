part of 'auth_login_cubit.dart';

@immutable
sealed class AuthLoginState {}

final class AuthLoginInitial extends AuthLoginState {}

final class AuthLoginLoading extends AuthLoginState {}

final class AuthLoginSuccess extends AuthLoginState {}

final class AuthLoginError extends AuthLoginState {
  final String erorrMessage;
  AuthLoginError({required this.erorrMessage});
}
