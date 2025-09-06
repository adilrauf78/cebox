import 'package:cebox/constants/assets_path.dart';
import 'package:cebox/constants/colors.dart';
import 'package:cebox/custom_widget/custom_button.dart';
import 'package:cebox/custom_widget/custom_text.dart';
import 'package:cebox/view/auth/signup_screen/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool hidden = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 55..h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap:(){
                            Navigator.pop(context);
                          },
                            child: SvgPicture.asset('${iconPath}arrowleft.svg')),
                        Text20(
                          text: 'Log In',
                        ),
                        SvgPicture.asset('${iconPath}file.svg'),
                      ],
                    ),
                  ),
                  SizedBox(height: 200..h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Container(
                      width: double.infinity,
                      child: TextField(
                        cursorColor: AppColor.white,
                        style: TextStyle(
                          color: AppColor.k0xFF999999,
                          fontSize: 17..sp,
                          fontWeight: FontWeight.w500,
                        ),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColor.white.withOpacity(.08),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: AppColor.text_color.withOpacity(.66),
                            ),
                            borderRadius: BorderRadius.circular(12..r),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: AppColor.text_color.withOpacity(.66),
                            ),
                            borderRadius: BorderRadius.circular(12..r),
                          ),
                          prefixIcon: Transform.scale(
                              scale: 0.5,
                              child: SvgPicture.asset('${iconPath}mail.svg')
                          ),
                          hintText: 'Enter your mail',
                          hintStyle: TextStyle(
                            color: AppColor.k0xFF999999,
                            fontSize: 17..sp,
                            fontWeight: FontWeight.w500,
                          )
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15..h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Container(
                      width: double.infinity,
                      child: TextField(
                        obscureText: hidden,
                        cursorColor: AppColor.white,
                        style: TextStyle(
                          color: AppColor.k0xFF999999,
                          fontSize: 17..sp,
                          fontWeight: FontWeight.w500,
                        ),
                        decoration: InputDecoration(
                            filled: true,
                            fillColor: AppColor.white.withOpacity(.08),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: AppColor.text_color.withOpacity(.66),
                              ),
                              borderRadius: BorderRadius.circular(12..r),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: AppColor.text_color.withOpacity(.66),
                              ),
                              borderRadius: BorderRadius.circular(12..r),
                            ),
                            prefixIcon: Transform.scale(
                                scale: 0.5,
                                child: SvgPicture.asset('${iconPath}lock.svg')
                            ),
                            hintText: 'Enter your password',
                            hintStyle: TextStyle(
                              color: AppColor.k0xFF999999,
                              fontSize: 17..sp,
                              fontWeight: FontWeight.w500,
                            ),
                          suffixIcon: GestureDetector(
                            onTap: () {
                              // Toggle the password visibility
                              setState(() {
                                hidden = !hidden;
                              });
                            },
                            child: Icon(
                              hidden ? Icons.visibility_off : Icons
                                  .visibility,
                              color: Color(0xFF9FA3A8),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12..h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text17(
                          text: 'Forget Password?',
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 15..h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Button(
                      text: 'Log In',
                    ),
                  ),
                  SizedBox(height: 15..h),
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
