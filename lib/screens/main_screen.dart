import 'package:facebook_design/AppPreferals/app_colors.dart';
import 'package:facebook_design/screens/Tabs/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentTab = 0;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      initialIndex: 0,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.whiteColor,
          appBar: AppBar(
            backgroundColor: AppColors.whiteColor,
            centerTitle: false,
            title: Text(
              'FaceBook',
              style: TextStyle(
                color: AppColors.blueColor,
                fontSize: 30,
                fontWeight: .bold,
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {},
                icon: SvgPicture.asset('lib/Assets/Icons/Plus.svg'),
              ),
              IconButton(
                onPressed: () {},
                icon: SvgPicture.asset('lib/Assets/Icons/Messenger.svg'),
              ),
              IconButton(
                onPressed: () {},
                icon: SvgPicture.asset('lib/Assets/Icons/Search.svg'),
              ),
            ],
            actionsPadding: EdgeInsets.only(bottom: 5),
            bottom: TabBar(
              onTap: (index) {
                currentTab = index;
                setState(() {});
              },
              unselectedLabelColor: AppColors.lightGrayColor,
              tabs: [
                Tab(
                  child: SvgPicture.asset(
                    'lib/Assets/Icons/Vector.svg',
                    colorFilter: ColorFilter.mode(
                      currentTab == 0
                          ? AppColors.blueColor
                          : AppColors.grayColor,
                      .srcIn,
                    ),
                  ),
                ),
                Tab(
                  child: SvgPicture.asset(
                    'lib/Assets/Icons/Group 17.svg',
                    colorFilter: ColorFilter.mode(
                      currentTab == 1
                          ? AppColors.blueColor
                          : AppColors.grayColor,
                      .srcIn,
                    ),
                  ),
                ),
                Tab(
                  child: SvgPicture.asset(
                    'lib/Assets/Icons/Store.svg',
                    colorFilter: ColorFilter.mode(
                      currentTab == 2
                          ? AppColors.blueColor
                          : AppColors.grayColor,
                      .srcIn,
                    ),
                  ),
                ),
                Tab(
                  child: SvgPicture.asset(
                    'lib/Assets/Icons/Profile.svg',
                    colorFilter: ColorFilter.mode(
                      currentTab == 3
                          ? AppColors.blueColor
                          : AppColors.grayColor,
                      .srcIn,
                    ),
                  ),
                ),

                Tab(
                  child: SvgPicture.asset(
                    'lib/Assets/Icons/Notification.svg',
                    colorFilter: ColorFilter.mode(
                      currentTab == 4
                          ? AppColors.blueColor
                          : AppColors.grayColor,
                      .srcIn,
                    ),
                  ),
                ),
                Tab(
                  child: CircleAvatar(
                    backgroundImage: AssetImage('lib/Assets/Icons/PP.jpg'),
                  ),
                ),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              HomeScreen(),
              HomeScreen(),
              HomeScreen(),
              HomeScreen(),
              HomeScreen(),
              HomeScreen(),
            ],
          ),
        ),
      ),
    );
  }
}
