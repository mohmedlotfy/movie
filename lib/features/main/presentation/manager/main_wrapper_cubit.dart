import 'package:flutter_bloc/flutter_bloc.dart';

class MainWrapperCubit extends Cubit<int> {
  MainWrapperCubit() : super(0);

  void changeTab(int index) {
    emit(index);
  }
}
