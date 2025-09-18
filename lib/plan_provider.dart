import 'package:flutter/material.dart';

class PlanProvider extends ChangeNotifier{
  final List<Map<String, dynamic>> plan = [];

  bool isInPlan(String name) {
    return plan.any((item) => item['name'] == name);
  }

  void addToPlan(Map<String,dynamic> item) {
    plan.add(item);
    notifyListeners();
  }

  void removeFromPlan(String name) {
    plan.removeWhere((item) => item['name'] == name);
    notifyListeners();
  }
}