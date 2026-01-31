import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/global/constants/app_constants.dart';
import 'package:fruits_hub_dashboard/core/global/manager/theme_cubit/theme_cubit.dart';
import 'package:fruits_hub_dashboard/core/global/theme/app_theme.dart';
import 'package:fruits_hub_dashboard/core/services/cache_service.dart';

import 'core/router/app_router.dart';

class FruitHubDashboard extends StatelessWidget {
  const FruitHubDashboard({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers:
      [
        BlocProvider(create: (_) => ThemeCubit()),
      ],
      child: BlocBuilder<ThemeCubit,int>(
        builder: (context, state) {
          return MaterialApp(
            title: 'Fruit Hub Admin',
            onGenerateRoute: AppRouter.onGenerateRoutes,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.getAppTheme(
            themeValue: CacheService().getInt(key: AppConstants.currentAppTheme)??state),
          );
        },
      ),
    );
  }
}