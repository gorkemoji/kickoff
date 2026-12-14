part of 'main_cubit.dart';

class MainState extends Equatable {
  final int currentIndex;
  final bool isSearchExpanded;

  const MainState({
    this.currentIndex = 0,
    this.isSearchExpanded = false,
  });

  MainState copyWith({
    int? currentIndex,
    bool? isSearchExpanded,
  }) {
    return MainState(
      currentIndex: currentIndex ?? this.currentIndex,
      isSearchExpanded: isSearchExpanded ?? this.isSearchExpanded,
    );
  }

  @override
  List<Object?> get props => [currentIndex, isSearchExpanded];
}
