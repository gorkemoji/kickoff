import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'main_state.dart';

class MainCubit extends Cubit<MainState> {
  MainCubit() : super(const MainState());

  void changeTab(int index) {
    if (state.currentIndex == index && !state.isSearchExpanded) return;
    emit(state.copyWith(currentIndex: index, isSearchExpanded: false));
  }

  void expandSearch() {
    if (state.isSearchExpanded) return;
    emit(state.copyWith(isSearchExpanded: true));
  }

  void collapseSearch() {
    if (!state.isSearchExpanded) return;
    emit(state.copyWith(isSearchExpanded: false));
  }
}
