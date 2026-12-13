import 'package:acc_dashboard/src/core/palette.dart';
import 'package:acc_dashboard/src/feature/connection/widget/connection_screen.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'ACC Dashboard',
    debugShowCheckedModeBanner: false,
    theme: darkTheme(),
    darkTheme: darkTheme(),
    themeMode: ThemeMode.dark,
    home: const ConnectionScreen(),
  );
}
