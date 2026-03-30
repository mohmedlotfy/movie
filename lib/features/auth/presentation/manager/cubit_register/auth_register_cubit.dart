import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:movie/core/services/firebase/auth_services.dart';

part 'auth_register_state.dart';

class AuthRegisterCubit extends Cubit<AuthRegisterState> {
  final AuthServices authServices;
  AuthRegisterCubit(this.authServices) : super(AuthInitial());

  Future<void> createAccount({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String profilePic,
  }) async {
    try {
      emit(AuthLoading());
      var user = await authServices.createAccount(
        profilePic: profilePic,
        name: name,
        email: email,
        password: password,
        phone: phone,
      );
      emit(AuthSuccess(user));
    } on FirebaseAuthException catch (e) {
      emit(AuthError(e.code));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
