import 'package:flutter/material.dart';

// HomeViewModel.dart 예시
class HomeViewModel with ChangeNotifier {
  int selectedIndex = 0; // 기본값을 0으로 설정

  void onItemTapped(int index) {
    selectedIndex = index;
    notifyListeners();
  }
}
