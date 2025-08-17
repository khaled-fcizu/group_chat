part of 'auth_bloc.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

class RegisterSuccess extends AuthState {}

class RegisterIntial extends AuthState {}

class RegisterLoading extends AuthState {}

class RegisterFailure extends AuthState {
  RegisterFailure({required this.errMessage});
  String errMessage;
}

class SignInSuccess extends AuthState {}

class SignInIntial extends AuthState {}

class SignInLoading extends AuthState {}

class SignInFailure extends AuthState {
  SignInFailure({required this.errMessage});
  String errMessage;
}
