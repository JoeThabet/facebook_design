import 'package:facebook_design/AppPreferals/app_colors.dart';
import 'package:facebook_design/screens/Tabs/post_item.dart';
import 'package:facebook_design/screens/Tabs/story_item.dart';
import 'package:facebook_design/screens/Tabs/story_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Size size = MediaQuery.sizeOf(context);
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 25.0, right: 11, left: 11),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage('lib/Assets/Icons/PP.jpg'),
                      radius: 20,
                    ),
                    SizedBox(width: 10),
                    Text(
                      "What's in Your Mind?",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight(500),
                        color: AppColors.grayColor,
                      ),
                    ),
                    Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: SvgPicture.asset('lib/Assets/Icons/Photos.svg'),
                    ),
                  ], //Row Childern
                ),
              ),
              SizedBox(height: 15),
              Divider(color: AppColors.grayColor),
              SizedBox(height: 18),
            ],
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 178,
            child: ListView.separated(
              itemCount: 20,
              separatorBuilder: (context, index) {
                return SizedBox(width: 10);
              },
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return CreateStroy();
                } else
                  return StoryItem();
              },
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Column(
            children: [
              SizedBox(height: 15),
              Divider(color: AppColors.grayColor),
              SizedBox(height: 18),
            ],
          ),
        ),
        SliverList.separated(
          itemCount: 10,
          itemBuilder: (context, index) => PostItem(),
          separatorBuilder: (context, index) =>
              Column(children: [SizedBox(height: 10),
              Divider(color: AppColors.blackColor,thickness: 1.5,)]),
        ),
      ],
    );
  }
}
