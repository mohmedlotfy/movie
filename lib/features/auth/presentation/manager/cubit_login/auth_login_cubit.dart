import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';
import 'package:movie/core/services/firebase/auth_services.dart';

part 'auth_login_state.dart';

class AuthLoginCubit extends Cubit<AuthLoginState> {
  final AuthServices authServices;
  AuthLoginCubit(this.authServices) : super(AuthLoginInitial());

  Future<void> loginAccount(String email, String password) async {
    try {
      emit(AuthLoginLoading());
      await authServices.signInWithEmailandPassword(email, password);
      emit(AuthLoginSuccess());
    } on FirebaseAuthException catch (e) {
      String errorMessage;

      if (e.code == 'invalid-credential') {
        errorMessage = 'Email or password is incorrect';
      } else if (e.code == 'too-many-requests') {
        errorMessage = 'Too many attempts, try again later';
      } else if (e.code == 'network-request-failed') {
        errorMessage = 'Check your internet connection';
      } else {
        errorMessage = 'Something went wrong: ${e.code}';
      }

      emit(AuthLoginError(erorrMessage: errorMessage));
    } catch (e) {
      emit(AuthLoginError(erorrMessage: 'Unexpected error occurred'));
    }
  }
}
