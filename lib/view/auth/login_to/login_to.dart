import 'package:cebox/constants/assets_path.dart';
import 'package:cebox/constants/colors.dart';
import 'package:cebox/custom_widget/custom_text.dart';
import 'package:cebox/view/auth/login_screen/login_screen.dart';
import 'package:cebox/view/auth/signup_screen/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LoginTo extends StatelessWidget {
  const LoginTo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    SizedBox(height: 65..h),
                    Center(
                  child: RichText(
                  text: TextSpan(
                  children: [
                    TextSpan(
                    text: 'Log in ',
                    style: TextStyle(
                        color: AppColor.primaryColor,
                        fontSize: 32..sp,
                        fontWeight: FontWeight.w600
                    ),
                  ),
                  TextSpan(
                    text: 'to Cebox ',
                    style: TextStyle(
                      color: AppColor.secondaryColor,
                      fontSize: 32..sp,
                      fontWeight: FontWeight.w600
                    ),
                  ),
                  ],
                      ),
                      ),
                ),
                    SizedBox(height: 32..h),
                    GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) =>LoginScreen()));
                      },
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        height: 50..h,
                        decoration: BoxDecoration(
                          color: AppColor.white.withOpacity(.08),
                          borderRadius: BorderRadius.circular(12..r),
                          border: Border.all(
                            color: AppColor.text_color.withOpacity(.66),
                          )
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset('${iconPath}user.svg'),
                            SizedBox(width: 10..w),
                            Text15(
                              text:'Use phone / E-mail / Username',
                            )
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 15..h),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 50..h,
                      decoration: BoxDecoration(
                          color: AppColor.white.withOpacity(.08),
                          borderRadius: BorderRadius.circular(12..r),
                          border: Border.all(
                            color: AppColor.text_color.withOpacity(.66),
                          )
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset('${iconPath}facebook.svg'),
                          SizedBox(width: 10..w),
                          Text15(
                            text:'Continue with Facebook',
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 15..h),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 50..h,
                      decoration: BoxDecoration(
                          color: AppColor.white.withOpacity(.08),
                          borderRadius: BorderRadius.circular(12..r),
                          border: Border.all(
                            color: AppColor.text_color.withOpacity(.66),
                          )
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset('${iconPath}instagram.svg'),
                          SizedBox(width: 10..w),
                          Text15(
                            text:'Continue with Instagram',
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 15..h),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 50..h,
                      decoration: BoxDecoration(
                          color: AppColor.white.withOpacity(.08),
                          borderRadius: BorderRadius.circular(12..r),
                          border: Border.all(
                            color: AppColor.text_color.withOpacity(.66),
                          )
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset('${iconPath}apple.svg'),
                          SizedBox(width: 10..w),
                          Text15(
                            text:'Continue with Iphone',
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 15..h),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 50..h,
                      decoration: BoxDecoration(
                          color: AppColor.white.withOpacity(.08),
                          borderRadius: BorderRadius.circular(12..r),
                          border: Border.all(
                            color: AppColor.text_color.withOpacity(.66),
                          )
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset('${iconPath}google.svg'),
                          SizedBox(width: 10..w),
                          Text15(
                            text:'Continue with Google',
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 15..h),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 50..h,
                      decoration: BoxDecoration(
                          color: AppColor.white.withOpacity(.08),
                          borderRadius: BorderRadius.circular(12..r),
                          border: Border.all(
                            color: AppColor.text_color.withOpacity(.66),
                          )
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset('${iconPath}twitter.svg'),
                          SizedBox(width: 10..w),
                          Text15(
                            text:'Continue with Twitter',
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 100..h),
                    Center(
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColor.k0xFF999999,
                          ),
                          children: [
                            TextSpan(
                              text: 'By continuing, you agree to our ',
                            ),
                            TextSpan(
                              text: 'Terms of Services ',
                              style: TextStyle(
                                color: AppColor.secondaryColor,
                              ),
                            ),
                            TextSpan(
                              text: 'and acknowledge that our ',
                            ),
                            TextSpan(
                              text: 'Privacy Policy ',
                              style: TextStyle(
                                color: AppColor.secondaryColor,
                              ),
                            ),
                            TextSpan(
                              text: 'to learn how we collect, use, and share your data',
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 24..h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Don\'t have an account? ',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 17..sp,
                            color: AppColor.text_color,
                          ),
                        ),
                        GestureDetector(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) =>SignupScreen()));
                          },
                          child: Text(
                            'Sign up',
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 17..sp,
                              color: AppColor.primaryColor,
                            ),
                          ),
                        )
                      ],
                    ),

                  ],
                ),
              ),
            ),
          ),
          Center(
            child: Container(
              width: 140..w,
              height: 5..h,
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadius.circular(100),
              ),
            ),
          ),
          SizedBox(height: 10..h),
        ],
      ),
    );
  }
}
