



import 'package:flutter/material.dart';

import 'core/router/app_router.dart';

class FruitHubDashboard extends StatelessWidget {
  const FruitHubDashboard({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fruit Hub Admin',
      onGenerateRoute: AppRouter.onGenerateRoutes,
      debugShowCheckedModeBanner: false,
    );
  }
}