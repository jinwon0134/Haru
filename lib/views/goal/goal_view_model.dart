import 'package:flutter/material.dart';
import 'package:haru_new/model/goal_model.dart';

class GoalViewModel extends ChangeNotifier {
  final List<Goal> _goals = [];

  List<Goal> get goals => _goals;

  void addGoal(String text) {
    _goals.add(Goal(text: text));
    notifyListeners();
  }

  void removeGoal(int index) {
    _goals.removeAt(index);
    notifyListeners();
  }

  void updateStatus(int index, String status) {
    _goals[index].status = status;
    notifyListeners();
  }
}
