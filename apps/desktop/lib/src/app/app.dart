import 'package:acc_desktop/src/app/shell.dart';
import 'package:acc_desktop/src/core/palette.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({this.autoStart = true, super.key});

  final bool autoStart;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'ACC Telemetry',
    debugShowCheckedModeBanner: false,
    theme: darkTheme(),
    themeMode: ThemeMode.dark,
    home: Shell(autoStart: autoStart),
  );
}
