import 'package:ecd/features/navigation/view/navigation.dart';
import 'package:ecd/utils/theme/theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const APP());
}

class APP extends StatelessWidget {
  const APP({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ECD Management',
      themeMode: ThemeMode.light,
      theme: CTheme.lightTheme,
      darkTheme: CTheme.darkTheme,
      home: MainPage(),
    );
  }
}
