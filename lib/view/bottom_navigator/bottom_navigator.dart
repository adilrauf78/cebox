import 'package:cebox/constants/assets_path.dart';
import 'package:cebox/constants/colors.dart';
import 'package:cebox/view/create_post/create_post.dart';
import 'package:cebox/view/create_post/post_video_screen.dart';
import 'package:cebox/view/create_post/video_editing_screen.dart';
import 'package:cebox/view/home_screen/home_screen.dart';
import 'package:cebox/view/live_screen/live_screen.dart';
import 'package:cebox/view/message_screen/message_screen.dart';
import 'package:cebox/view/profile_screen/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class NavigationScreen extends StatefulWidget {
  final int initialTab;

  const NavigationScreen({Key? key, this.initialTab = 0}) : super(key: key);

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  late int currentTab;

  @override
  void initState() {
    super.initState();
    currentTab = widget.initialTab;
  }

  List<Widget> _pages = [
    HomeScreen(),
    LiveScreen(),
    CreatePost(),
    MessageScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: _shouldShowBottomNavigationBar()
          ? BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentTab,
        onTap: (index) {
          setState(() {
            currentTab = index;
          });
        },
        backgroundColor: Color(0xFF161919),
        selectedItemColor: AppColor.primaryColor,
        unselectedItemColor: AppColor.k0xFF999999,
        unselectedLabelStyle: TextStyle(
          fontSize: 12..sp,
          fontWeight: FontWeight.w400,
        ),
        selectedLabelStyle: TextStyle(
          fontSize: 12..sp,
          fontWeight: FontWeight.w400,
        ),
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "${iconPath}home.svg",
              color: currentTab == 0 ? AppColor.primaryColor : AppColor.k0xFF999999,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "${iconPath}video.svg",
              color: currentTab == 1 ? AppColor.primaryColor : AppColor.k0xFF999999,
            ),
            label: 'Live',
          ),
          BottomNavigationBarItem(
            icon: Transform.scale(
              scale: 0.9,
              child: SvgPicture.asset(
                "${iconPath}video1.svg",
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "${iconPath}message.svg",
              color: currentTab == 3 ? AppColor.primaryColor : AppColor.k0xFF999999,
            ),
            label: 'Message',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "${iconPath}person.svg",
              color: currentTab == 4 ? AppColor.primaryColor : AppColor.k0xFF999999,
            ),
            label: 'Profile',
          ),
        ],
      )
          : null, // Hide the BottomNavigationBar
      body: _pages[currentTab],
    );
  }

  bool _shouldShowBottomNavigationBar() {
    return currentTab != 1 && currentTab != 2;
  }
}


