import 'package:flutter/material.dart';
import 'core/navigation/app_router.dart';

void main() {
  runApp(const PlotlineApp());
}

class PlotlineApp extends StatelessWidget {
  const PlotlineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Plotline',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      routerConfig: AppRouter.router,
    );
  }
}
