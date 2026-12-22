import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

import 'app_router.dart';
import 'core/app_theme.dart';

void main() {
  usePathUrlStrategy();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'PustakaKu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.temaUtama,
      routerConfig: appRouter,
    );
  }
}
