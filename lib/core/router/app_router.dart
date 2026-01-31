



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/router/routes.dart';
import 'package:fruits_hub_dashboard/features/add_product/presentation/views/screens/add_product_screeen.dart';
import 'package:fruits_hub_dashboard/features/dashboard/presentation/views/screens/dashboard_screen.dart';

abstract class AppRouter
{

  static Route? onGenerateRoutes(RouteSettings settings)
  {
    switch(settings.name)
    {
      case Routes.dashboardScreen:
        return _buildScreen(widget: DashboardScreen());

      case Routes.addProductScreen:
        return _buildScreen(widget: AddProductScreen());

      default:
        return _buildDefaultScreen();

    }

  }


  static MaterialPageRoute _buildScreen({required Widget widget,RouteSettings? settings})
  {
    return MaterialPageRoute(builder: (_)=> widget ,settings: settings);
  }

  static MaterialPageRoute _buildDefaultScreen()
  =>MaterialPageRoute(builder: (_)=> Scaffold(
    body: SafeArea(
      child: Column(
      children: [
        Center(child: Text('No Route Found'),),
      ],
    )),
  ));




}