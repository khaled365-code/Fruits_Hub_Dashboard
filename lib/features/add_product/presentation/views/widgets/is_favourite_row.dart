


import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/widgets/custom_check_box.dart';

class IsFavouriteRow extends StatelessWidget {
  const IsFavouriteRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children:
      [
        CustomCheckBox(),
        Expanded(child: SizedBox(width: 10,)),
        Text('Is Featured item',style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),)

      ],
    );
  }
}
