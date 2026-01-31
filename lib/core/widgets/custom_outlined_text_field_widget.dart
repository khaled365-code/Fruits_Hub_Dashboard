


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fruits_hub_dashboard/core/global/constants/app_constants.dart';

class CustomOutlinedTextField extends StatelessWidget {
  const CustomOutlinedTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.contentPadding,
    this.validator,
    this.textFormatterList,
    this.maxLines,this.maxLength,
    required this.keyBoardType,
    this.onFieldSubmitted,this.inputDataStyle,
    this.textInputAction,this.obSecureText=false,
    this.suffix, this.prefix,this.textAlign,
    this.onSaved,
    this.textDirection});

  final String hintText;
  final TextEditingController? controller;
  final EdgeInsetsGeometry? contentPadding;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? textFormatterList;
  final int? maxLines,maxLength;
  final TextInputType keyBoardType;
  final Function(String)? onFieldSubmitted;
  final TextStyle? inputDataStyle;
  final TextInputAction? textInputAction;
  final bool obSecureText;
  final Widget? suffix;
  final Widget? prefix;
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  final void Function(String?)? onSaved;


  @override
  Widget build(BuildContext context) {
    return TextFormField(
    textDirection: textDirection,
    textAlign: textAlign??TextAlign.start,
    maxLines: maxLines,
    enabled: true,
    maxLength: maxLength,
    keyboardType: keyBoardType,
    onFieldSubmitted: onFieldSubmitted,
    inputFormatters: textFormatterList,
    validator: validator,
    controller: controller,
    onSaved: onSaved,
    style: inputDataStyle ?? AppConstants.inputDataTextStyle,
      textInputAction: textInputAction,
      obscureText: obSecureText,
      decoration: InputDecoration(
        suffixIcon: suffix,
        prefixIcon: prefix,
        hintText: hintText,
        enabledBorder: Theme.of(context).inputDecorationTheme.enabledBorder,
        focusedBorder: Theme.of(context).inputDecorationTheme.focusedBorder,
        errorBorder: Theme.of(context).inputDecorationTheme.errorBorder,
        hintStyle: Theme.of(context).inputDecorationTheme.hintStyle,
        filled: true,
        fillColor: Theme.of(context).inputDecorationTheme.fillColor,
        contentPadding: contentPadding,
      ),
    );
  }
}
