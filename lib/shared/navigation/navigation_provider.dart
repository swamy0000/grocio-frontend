import 'package:flutter/material.dart';

class NavigationProvider extends ChangeNotifier {
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void changeTab(int index) {
    if (_currentIndex == index) return;

    _currentIndex = index;
    notifyListeners();
  }

  void goHome() => changeTab(0);

  void goCategories() => changeTab(1);

  void goCart() => changeTab(2);

  void goProfile() => changeTab(3);
}
