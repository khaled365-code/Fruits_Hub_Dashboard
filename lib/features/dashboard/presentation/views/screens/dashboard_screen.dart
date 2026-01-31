


import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/widgets/shared_button.dart';

import '../../../../../core/router/routes.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(child:
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children:
          [
             SharedButton(btnText: 'Add Data', onPressedBtn: (){
               Navigator.pushNamed(context, Routes.addProductScreen);
             }),
          ],
        ),
      )
      ),
    );
  }
}
