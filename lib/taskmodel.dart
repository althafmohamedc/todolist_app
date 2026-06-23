import 'package:flutter/material.dart';

class Taskmodel {
  String title;
  bool is_completed;

  Taskmodel({required this.title, this.is_completed = false});
  void toggle() {
     is_completed = !is_completed;
  }
}
