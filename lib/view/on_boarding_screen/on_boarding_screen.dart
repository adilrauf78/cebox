import 'package:cebox/constants/assets_path.dart';
import 'package:cebox/constants/colors.dart';
import 'package:cebox/custom_widget/custom_button.dart';
import 'package:cebox/view/auth/login_to/login_to.dart';
import 'package:cebox/view/auth/signup_screen/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('${imagePath}image.jpeg'),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.75),
                  BlendMode.darken,
                ),
              )
            ),
          ),
          Positioned(
            left:20,
            top:320,
            right:20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Cebox',
                  style: TextStyle(
                    color: AppColor.primaryColor,
                    fontSize: 56..sp,
                    fontWeight: FontWeight.w600
                  ),
                ),
                Text(
                  'LIVE STREAMING',
                  style: TextStyle(
                    color: AppColor.text_color,
                    fontSize: 24..sp,
                    fontWeight: FontWeight.w400
                  ),
                ),
                SizedBox(height:70..h),
                InkWell(
                  onTap: (){
                    setState(() {
                      currentIndex = 0;
                    });
                    Navigator.push(context, MaterialPageRoute(builder: (context) => LoginTo()));
                  },
                  child: Button(
                    text: 'Login',
                    backgroundColor: currentIndex == 0 ? AppColor.primaryColor : Colors.transparent,
                    border: AppColor.white.withOpacity(.4),

                  ),
                ),
                SizedBox(height:15..h),
                InkWell(
                  onTap: (){
                    setState(() {
                      currentIndex = 1;
                    });
                    Navigator.push(context, MaterialPageRoute(builder: (context)  => SignupScreen()));
                  },
                  child: Button(
                    text: 'Sign Up',
                    backgroundColor: currentIndex == 1 ? AppColor.primaryColor : Colors.transparent,
                    border: AppColor.white.withOpacity(.4),

                  ),
                ),

              ],
            ),
          ),
          Positioned(
            bottom: 5,
            left: 0,right: 0,
            child: Center(
              child: Container(
                width: 140..w,
                height: 5..h,
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
