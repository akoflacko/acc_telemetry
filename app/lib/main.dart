import 'package:acc_dashboard/src/app/app.dart';
import 'package:acc_dashboard/src/app/dependencies.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(DependenciesScope(dependencies: Dependencies.production(), child: const App()));
}
