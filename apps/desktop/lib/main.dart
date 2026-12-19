import 'package:acc_desktop/src/app/app.dart';
import 'package:acc_desktop/src/app/dependencies.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dependencies = await Dependencies.initialize();
  runApp(DependenciesScope(dependencies: dependencies, child: const App()));
}
