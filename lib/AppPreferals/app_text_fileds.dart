import 'package:facebook_design/AppPreferals/app_colors.dart';
import 'package:flutter/material.dart';

class AppTextFileds extends StatefulWidget {
  final String hintText;
  final TextEditingController? controller;
  final bool password;
  final TextInputType type;
  final String? Function(String?)? validator;
  const AppTextFileds({
    super.key,
    required this.hintText,
    required this.controller,
    this.password = false,
    this.type = TextInputType.text,
    this.validator,
  });

  @override
  State<AppTextFileds> createState() => _AppTextFiledsState();
}

class _AppTextFiledsState extends State<AppTextFileds> {
  late bool isPassWord;
  @override
  void initState() {
    super.initState();
    isPassWord = widget.password;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: widget.validator,
      obscureText: isPassWord,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: TextStyle(color: AppColors.grayColor, fontSize: 16),
        filled: true,
        fillColor: AppColors.lightGrayColor.withAlpha(47),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.grayColor, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.grayColor, width: 1),
        ),
        suffixIcon: widget.password
            ? IconButton(
                onPressed: () {
                  setState(() {
                    isPassWord = !isPassWord;
                  });
                },
                icon: isPassWord
                    ? Icon(Icons.visibility_off, color: AppColors.grayColor)
                    : Icon(Icons.visibility, color: AppColors.grayColor),
              )
            : null,
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.grayColor, width: 1),
        ),
      ),
    );
  }
}
