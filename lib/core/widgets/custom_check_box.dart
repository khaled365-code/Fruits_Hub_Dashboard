


import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/app_colors.dart';

class CustomCheckBox extends StatefulWidget {
  const CustomCheckBox({super.key});

  @override
  State<CustomCheckBox> createState() => _CustomCheckBoxState();
}

class _CustomCheckBoxState extends State<CustomCheckBox> {


  bool _isChecked = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        _isChecked=!_isChecked;
        setState((){});
      },
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: _isChecked ? AppColors.primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: AppColors.cDDDFDF,
            width: 1.5
          )
        ),
        child: _isChecked ? Center(child: Icon(Icons.check,color: AppColors.white,size: 18)):SizedBox.shrink(),
      ),
    );
  }
}
