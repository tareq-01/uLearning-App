import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'u_learing_state.dart';

class ULearningNotifier extends StateNotifier<ULearingState> {
  ULearningNotifier() : super(ULearingState());

  final PageController pageController = PageController();

  void onPageChanged(int index) {
    state = state.copyWith(currentIndex: index);
  }

  void next() {
    if (state.currentIndex< 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.linear,
      );
    }
  }
}

final uLearningProvider=StateNotifierProvider< ULearningNotifier, ULearingState>((ref){
  return ULearningNotifier();
});

