import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';
import 'package:movie/core/services/firebase/auth_services.dart';

part 'google_state.dart';

class GoogleCubit extends Cubit<GoogleState> {
  final AuthServices authServices;
  GoogleCubit(this.authServices) : super(GoogleInitial());

  Future<void> signInWithGoogle() async {
    try {
      emit(GoogleLoading());
      await authServices.signInWithGoogle();
      emit(GoogleSuccess());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'account-exists-with-different-credential') {
        emit(
          GoogleError(
            'The account already exists with a different credential.',
          ),
        );
      } else if (e.code == 'invalid-credential') {
        emit(
          GoogleError('Error occurred while accessing credentials. Try again.'),
        );
      } else {
        emit(GoogleError(e.code.toString()));
      }
    } catch (e) {
      emit(GoogleError(e.toString()));
    }
  }
}
