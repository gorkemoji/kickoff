import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'main_state.dart';

class MainCubit extends Cubit<MainState> {
  MainCubit() : super(const MainState(currentIndex: 0));

  void changeTab(int index) {
    if (state.currentIndex == index) return;
    emit(MainState(currentIndex: index));
  }
}