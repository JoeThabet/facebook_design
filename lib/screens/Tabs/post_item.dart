import 'package:facebook_design/AppPreferals/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PostItem extends StatelessWidget {
  const PostItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundImage: AssetImage('lib/Assets/Icons/route.jpg'),
              ),
              SizedBox(width: 10),
              Column(
                children: [
                  Text(
                    'Route',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight(500)),
                  ),
                  SizedBox(height: 3),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '8h',
                        style: TextStyle(
                          color: AppColors.grayColor,
                          fontSize: 12,
                          fontWeight: FontWeight(500),
                        ),
                      ),
                      SizedBox(width: 5),
                      Icon(Icons.public, color: AppColors.grayColor, size: 13),
                    ],
                  ),
                ],
              ),
              Spacer(),
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.more_horiz_outlined,
                  color: AppColors.blackColor,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 5),
        Image.asset('lib/Assets/Icons/Rectangle 10.png'),
        SizedBox(height: 10),
        Padding(
          padding: .symmetric(horizontal: 16),
          child: Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: SvgPicture.asset('lib/Assets/Icons/heart-2.svg'),
              ),
              IconButton(
                onPressed: () {},
                icon: SvgPicture.asset('lib/Assets/Icons/Chat_Dots.svg'),
              ),
              IconButton(
                onPressed: () {},
                icon: SvgPicture.asset('lib/Assets/Icons/Paper_Plane.svg'),
              ),
              Spacer(),
              IconButton(
                onPressed: () {},
                icon: SvgPicture.asset('lib/Assets/Icons/Bookmark.svg'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
