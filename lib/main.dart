
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist_app/home.dart';
import 'package:todolist_app/taskcontroller.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Taskcontroller(),
      child: MaterialApp(debugShowCheckedModeBanner: false, home: Home()),
    ),
  );
}
