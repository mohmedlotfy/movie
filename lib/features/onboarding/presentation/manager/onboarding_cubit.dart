import 'package:flutter_bloc/flutter_bloc.dart';

class OnboardingCubit extends Cubit<int> {
  OnboardingCubit() : super(0);

  void pageChanged(int index) {
    emit(index);
  }

  void nextPage() {
    if (state < 5) {
      emit(state + 1);
    }
  }
}
