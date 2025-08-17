import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthEvent>((event, emit) async {
      if (event is SignInEvent) {
        emit(SignInLoading());
        try {
          UserCredential user = await FirebaseAuth.instance
              .signInWithEmailAndPassword(
                email: event.email,
                password: event.password,
              );
          emit(SignInSuccess());
        } on FirebaseAuthException catch (e) {
          if (e.code == 'user-not-found') {
            emit(SignInFailure(errMessage: 'user not found'));
          } else if (e.code == 'wrong-password') {
            emit(SignInFailure(errMessage: 'wrong password'));
          }
        } catch (e) {
          emit(SignInFailure(errMessage: 'something went wrong'));
        }
      }
    });
  }
}
