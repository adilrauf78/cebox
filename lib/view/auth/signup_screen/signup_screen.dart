import 'package:cebox/constants/assets_path.dart';
import 'package:cebox/constants/colors.dart';
import 'package:cebox/custom_widget/custom_button.dart';
import 'package:cebox/custom_widget/custom_text.dart';
import 'package:cebox/view/auth/login_screen/login_screen.dart';
import 'package:cebox/view/bottom_navigator/bottom_navigator.dart';
import 'package:cebox/view/profile_screen/profile_screen.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool isChecked = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 55..h),
                    Padding(
                      padding: const EdgeInsets.only(right: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                              onTap:(){
                                Navigator.pop(context);
                              },
                              child: SvgPicture.asset('${iconPath}arrowleft.svg')),
                          Text20(
                            text: 'Sign up',
                          ),
                          SvgPicture.asset('${iconPath}file.svg'),
                        ],
                      ),
                    ),
                    SizedBox(height: 90..h),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 50..h,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12..r),
                          color: AppColor.white.withOpacity(.08),
                          border: Border.all(
                            color: AppColor.text_color.withOpacity(.66),
                          )
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: MediaQuery.of(context).size.width * .25,
                            child: CountryCodePicker(
                              // flagWidth: 90,
                              padding: const EdgeInsets.all(0),
                              boxDecoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.transparent
                                  ),
                                ]
                              ),
                              // countryList: countryList,
                              textStyle: TextStyle(
                                color: AppColor.k0xFF999999,
                                fontSize: 17..sp,
                                fontWeight: FontWeight.w500,
                              ),

                              initialSelection: "US",
                            ),
                          ),
                          SizedBox(width: 5..w),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 7.0),
                            child: VerticalDivider(
                              color: Color(0xFF666666),
                              thickness: 1,
                            ),
                          ),
                          SizedBox(width: 5
                            ..w),
                          Container(
                            width: MediaQuery.of(context).size.width * .55,
                            child: TextField(
                              cursorColor: AppColor.white,
                              style: TextStyle(
                                color: AppColor.k0xFF999999,
                                fontSize: 17..sp,
                                fontWeight: FontWeight.w500,
                              ),
                              keyboardType: TextInputType.phone,
                              decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: '+1 212 XXX XXXX',
                                  hintStyle: TextStyle(
                                    color: AppColor.k0xFF999999,
                                    fontSize: 17..sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 15..h),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isChecked = !isChecked;
                        });
                      },
                      child: Row(
                        children: [
                        SizedBox(
                          width: 24..w,
                          height: 24..h,
                          child: Checkbox(
                          value: isChecked,
                          onChanged: (value) {
                            setState(() {
                              isChecked = value!;
                            });
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                          side: BorderSide(
                            color: AppColor.white, // Border color
                            width: 2,
                          ),
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          fillColor: MaterialStateProperty.resolveWith((states) {
                            if (states.contains(MaterialState.selected)) {
                              return AppColor.primaryColor;
                            }
                            return Colors.transparent;
                          }),
                          checkColor: AppColor.white,
                                      ),
                        ),
                          SizedBox(width: 6..w),
                          Expanded(
                            child: Text(
                              'Save log in info to log in automatically next time',
                              style: TextStyle(
                                color: AppColor.k0xFF999999,
                                fontSize: 15..sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 25..h),
                    GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)  => NavigationScreen()));
                      },
                      child: Button(
                        text: 'Sign up',
                      ),
                    ),
                    SizedBox(height: 10..h),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 0.5..h,
                            color: AppColor.text_color,
                          ),
                        ),
                        Container(
                          width: 43..w,
                          height: 28..h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8..r),
                            border: Border.all(
                              color: AppColor.white.withOpacity(.66),
                            )
                          ),
                          child: Center(
                            child: Text17(
                              text: 'OR',
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: 0.5..h,
                            color: AppColor.text_color,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 25..h),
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
                    SizedBox(height: 50..h),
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
                           'Already have an account? ',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 17..sp,
                            color: AppColor.text_color,
                          ),
                        ),
                        SizedBox(height: 25..h),
                        GestureDetector(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) =>LoginScreen()));
                          },
                          child: Text(
                            'Log In',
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
      ),
    );
  }
}
