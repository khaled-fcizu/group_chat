part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

class SignInEvent extends AuthEvent {
  String email, password;
  SignInEvent({required this.email, required this.password});
}

class RegisterEvent extends AuthEvent {}
