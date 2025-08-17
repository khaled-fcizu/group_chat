import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  Future<void> userRegister({
    required String email,
    required String password,
  }) async {
    emit(RegisterLoading());
    try {
      UserCredential user = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: email,
            password: password,
          );
      emit(RegisterSuccess());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        emit(RegisterFailure(errMessage: 'email already used'));
      } else if (e.code == 'weak-password') {
        emit(RegisterFailure(errMessage: 'weak password'));
      }
    } catch (e) {
      emit(RegisterFailure(errMessage: 'There was an error'));
    }
  }

  Future<void> signInUser({
    required String email,
    required String password,
  }) async {
    emit(SignInLoading());
    try {
      UserCredential user = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: email,
            password: password,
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
}
