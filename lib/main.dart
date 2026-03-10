import 'package:flutter/material.dart';
import 'package:learning/config/di/di.dart';
import 'package:learning/my_app.dart';

void main() {
  configureDependencies();
  runApp(const MyApp());
}
