import 'package:facebook_design/AppPreferals/app_colors.dart';
import 'package:flutter/material.dart';

class CreateStroy extends StatelessWidget {
  const CreateStroy({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return SizedBox(
      height: 176,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.only(
                    topRight: Radius.circular(15),
                    topLeft: Radius.circular(15),
                  ),
                  child: Image.asset(
                    fit: BoxFit.cover,
                    'lib/Assets/Icons/PP.jpg',
                    width: 112,
                    height: 124,
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.02),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                padding: EdgeInsets.all(1),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.blueColor,
                  border: Border.all(color: AppColors.whiteColor, width: 1),
                ),
                child: Icon(Icons.add, color: AppColors.whiteColor),
              ),
              SizedBox(height: size.height * 0.02),
              Text(
                'Creat a story',
                style: TextStyle(
                  color: AppColors.blackColor,
                  fontSize: 12,
                  fontWeight: FontWeight(600),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
