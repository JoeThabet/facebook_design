import 'package:facebook_design/AppPreferals/app_buttons.dart';
import 'package:facebook_design/AppPreferals/app_colors.dart';
import 'package:facebook_design/AppPreferals/app_text_fileds.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Form(
          key: _key,
          child: Padding(
            padding: EdgeInsetsGeometry.only(
              top: size.height * .04,
              left: 20,
              right: 20,
              bottom: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(Icons.facebook, color: AppColors.blueColor, size: 150),
                SizedBox(height: size.height * .035),
                AppTextFileds(
                  hintText: 'Mobile Number or Email Address',
                  controller: TextEditingController(),
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Email is requierd';
                    }

                    final bool emailValid = RegExp(
                      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                    ).hasMatch(val);
                    if (!emailValid) {
                      return 'Invalid Email';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15),
                AppTextFileds(
                  hintText: 'Password',
                  controller: TextEditingController(),
                  password: true,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Password is requierd';
                    }
                    if (val.length < 6) {
                      return 'Password must be atleast 6 charecters';
                    }
                    return null;
                  },
                ),
                SizedBox(height: size.height * .05),
                AppButtons(
                  backGroundColor: AppColors.blueColor,
                  textColor: AppColors.transparentColor,
                  text: 'Login',
                  onPressed: () {
                    if (_key.currentState!.validate()) {
                      
                    }
                  },
                ),
                SizedBox(height: 10),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'Forget Password ?',
                    style: TextStyle(color: AppColors.grayColor),
                  ),
                ),
                Spacer( flex: 10,),//makes space till the bottom of the screen.
                AppButtons(onPressed: () {},
                  backGroundColor: AppColors.whiteColor,
                  textColor: AppColors.lightGrayColor,
                  text: 'Creat Account',
                ),
                Image.asset('lib/Assets/Icons/Meta Logo.png'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
