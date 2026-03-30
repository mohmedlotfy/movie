part of 'auth_register_cubit.dart';

sealed class AuthRegisterState {}

final class AuthInitial extends AuthRegisterState {}

class AuthLoading extends AuthRegisterState {}

class AuthSuccess extends AuthRegisterState {
  final User? user;
  AuthSuccess(this.user);
}

class AuthError extends AuthRegisterState {
  final String error;
  AuthError(this.error);
}
