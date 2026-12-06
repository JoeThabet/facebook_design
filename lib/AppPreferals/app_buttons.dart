import 'package:facebook_design/AppPreferals/app_colors.dart';
import 'package:flutter/material.dart';

class AppButtons extends StatelessWidget {
  final void Function()? onPressed;
  final String text;
  final Color backGroundColor;
  final Color textColor;
  final Color borderColor;

  const AppButtons({
    super.key,
    required this.backGroundColor,
    required this.textColor,
    required this.text,
    this.onPressed,
    this.borderColor = AppColors.blueColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.blueColor,
        padding: EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
        side: BorderSide(color: borderColor, width: 1),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
        textAlign: TextAlign.center,
      ),
    );
  }
}
