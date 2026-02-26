import 'package:flutter/material.dart';

import 'core/app_theme.dart';
import 'features/home/presentation/app_shell.dart';

void main() {
  runApp(const IqromaxApp());
}

class IqromaxApp extends StatelessWidget {
  const IqromaxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IQROMAX',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const AppShell(),
    );
  }
}
