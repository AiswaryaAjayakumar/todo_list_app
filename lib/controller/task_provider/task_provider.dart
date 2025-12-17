import 'package:flutter/material.dart';

class TaskProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _tasks = [];

  List<Map<String, dynamic>> get tasks => _tasks;

  void addTask(Map<String, dynamic> task) {
    _tasks.add(task);
    notifyListeners();
  }
}
