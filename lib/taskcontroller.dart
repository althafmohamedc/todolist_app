//import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:todolist_app/taskmodel.dart';

class Taskcontroller extends ChangeNotifier {
  final List<Taskmodel> _tasklist = [];
  List<Taskmodel> get tasklist => _tasklist;
  void addtodo(String typedData) {
    _tasklist.add(Taskmodel(title: typedData));
    notifyListeners();
  }

  void deletetodo(Taskmodel fulldata) {
    _tasklist.remove(fulldata);
    notifyListeners();
  }

  void competetodo(Taskmodel fulldata) {
    fulldata.toggle();
    notifyListeners();
  }
}
