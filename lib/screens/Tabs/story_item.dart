import 'package:facebook_design/AppPreferals/app_colors.dart';
import 'package:flutter/material.dart';

class StoryItem extends StatelessWidget {
  const StoryItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 112,
      height: 178,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(
          image: AssetImage('lib/Assets/Icons/realGoat.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,

              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.blueColor, width: 1.5),
                image: DecorationImage(
                  image: AssetImage('lib/Assets/Icons/goat.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
              // child: CircleAvatar(backgroundImage: AssetImage('lib/Assets/Icons/goat.jpg'),),
            ),
          ],
        ),
      ),
    );
  }
}
