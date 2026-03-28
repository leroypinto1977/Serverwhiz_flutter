import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import 'app_shell.dart';

class ServerWhizApp extends StatelessWidget {
  const ServerWhizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'ServerWhiz',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.cupertino(),
      // Material fallback for widgets like Divider, GridView, etc.
      localizationsDelegates: const [
        DefaultMaterialLocalizations.delegate,
        DefaultWidgetsLocalizations.delegate,
        DefaultCupertinoLocalizations.delegate,
      ],
      home: Theme(
        data: AppTheme.materialFallback(),
        child: const AppShell(),
      ),
    );
  }
}
