import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';
import 'package:movie/core/services/firebase/auth_services.dart';

part 'forget_password_state.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  final AuthServices authServices;
  ForgetPasswordCubit(this.authServices) : super(ForgetPasswordInitial());

  Future<void> verifyEmail(String email) async {
    try {
      emit(ForgetPasswordLoading());
      await authServices.verifyEmail(email);
      emit(ForgetPasswordSuccess());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        emit(ForgetPasswordError(message: 'User not found'));
      } else {
        emit(ForgetPasswordError(message: e.code));
      }
    } catch (e) {
      emit(ForgetPasswordError(message: e.toString()));
    }
  }
}
