import 'package:flutter/material.dart';
import 'package:{{project_name.snakeCase()}}/feature/view/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const App());
}
