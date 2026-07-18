import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/app_shell/presentation/app_shell.dart';

class RoseApp extends StatelessWidget {
  const RoseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rose',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const AppShell(),
    );
  }
}
