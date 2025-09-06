import 'package:cebox/constants/assets_path.dart';
import 'package:cebox/constants/colors.dart';
import 'package:cebox/custom_widget/custom_button.dart';
import 'package:cebox/custom_widget/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:toggle_switch/toggle_switch.dart';

class Subscription extends StatefulWidget {
  const Subscription({super.key});

  @override
  State<Subscription> createState() => _SubscriptionState();
}

class _SubscriptionState extends State<Subscription> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.text_color,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 55..h),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                    onTap:(){
                      Navigator.pop(context);
                    },
                    child: SvgPicture.asset('${iconPath}arrowleft.svg',color: AppColor.black,)),
                Text20(
                  text: 'Choose Your Plan',
                  color: AppColor.k0xFF333333,
                ),
                SvgPicture.asset('${iconPath}notificationbing.svg',),
              ],
            ),
          ),
          SizedBox(height: 15..h),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 20..h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    child: ToggleSwitch(
                      minWidth: double.infinity,
                      minHeight: 35,
                      cornerRadius: 50,
                      activeBgColors: [[AppColor.primaryColor], [AppColor.primaryColor]],
                      activeFgColor: AppColor.white,
                      inactiveBgColor: AppColor.white,
                      inactiveFgColor: AppColor.k0xFF333333,
                      initialLabelIndex: 0,
                      totalSwitches: 2,
                      labels: ['Monthly Plans', 'Yearly Plans'],
                      radiusStyle: true,
                      fontSize: 15..sp,
                    ),
                  ),
                  SizedBox(height: 15..h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text20(
                      text: 'Subscription Plans',
                      color: AppColor.k0xFF333333,
                    ),
                  ),
                  SizedBox(height: 12..h),
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        currentIndex = 0;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18..r),
                          color: AppColor.white,
                          border: Border.all(
                              color: currentIndex == 0?  AppColor.primaryColor : Colors.transparent,
                              width: 2
                          ),
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                              decoration: BoxDecoration(
                                color: Color(0xFF3887FE),
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(16..r),
                                  topLeft: Radius.circular(16..r),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SvgPicture.asset('${iconPath}crown.svg'),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Text17(
                                        text: 'Basic Plan',
                                        color: AppColor.white,
                                      ),
                                      RichText(
                                        text: TextSpan(
                                            children: [
                                              TextSpan(
                                                  text: '\$9.99 ',
                                                  style: TextStyle(
                                                      color: AppColor.white,
                                                      fontSize: 20..sp,
                                                      fontWeight: FontWeight.w600
                                                  )
                                              ),
                                              TextSpan(
                                                  text: '/Month',
                                                  style: TextStyle(
                                                      color: AppColor.white,
                                                      fontSize: 12..sp,
                                                      fontWeight: FontWeight.w400
                                                  )
                                              ),
                                            ]
                                        ),
                                      )
                                    ],
                                  ),
                                  SvgPicture.asset('${iconPath}checkmark.svg'),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(left: 20,right: 20,top: 8,bottom: 20),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}tick.svg'),
                                      SizedBox(width: 12..w,),
                                      Text15(
                                        text: 'View live stream',
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF787878),
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 5..h),
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}tick.svg'),
                                      SizedBox(width: 12..w,),
                                      Text15(
                                        text: 'Limited chat access',
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF787878),
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 5..h),
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}tick.svg'),
                                      SizedBox(width: 12..w,),
                                      Text15(
                                        text: 'Limited Reply.',
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF787878),
                                      )
                                    ],
                                  ),

                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12..h),
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        currentIndex = 1;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18..r),
                          color: AppColor.white,
                          border: Border.all(
                              color: currentIndex == 1 ?  AppColor.primaryColor : Colors.transparent,
                              width: 2
                          ),
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                              decoration: BoxDecoration(
                                color: Color(0xFF2ECC71),
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(16..r),
                                  topLeft: Radius.circular(16..r),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SvgPicture.asset('${iconPath}crown.svg'),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Text17(
                                        text: 'Pro Plan',
                                        color: AppColor.white,
                                      ),
                                      RichText(
                                        text: TextSpan(
                                            children: [
                                              TextSpan(
                                                  text: '\$19.99 ',
                                                  style: TextStyle(
                                                      color: AppColor.white,
                                                      fontSize: 20..sp,
                                                      fontWeight: FontWeight.w600
                                                  )
                                              ),
                                              TextSpan(
                                                  text: '/Month',
                                                  style: TextStyle(
                                                      color: AppColor.white,
                                                      fontSize: 12..sp,
                                                      fontWeight: FontWeight.w400
                                                  )
                                              ),
                                            ]
                                        ),
                                      )
                                    ],
                                  ),
                                  SizedBox(width: 24..w,),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(left: 20,right: 20,top: 8,bottom: 20),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}tick.svg'),
                                      SizedBox(width: 12..w,),
                                      Text15(
                                        text: 'High quality streaming ',
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF787878),
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 5..h),
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}tick.svg'),
                                      SizedBox(width: 12..w,),
                                      Text15(
                                        text: 'Full chat access',
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF787878),
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 5..h),
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}tick.svg'),
                                      SizedBox(width: 12..w,),
                                      Text15(
                                        text: 'Priority viewer support.',
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF787878),
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 5..h),
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}tick.svg'),
                                      SizedBox(width: 12..w,),
                                      Text15(
                                        text: 'Extended Follower Capabilities',
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF787878),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12..h),
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        currentIndex =2;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18..r),
                          color: AppColor.white,
                          border: Border.all(
                              color: currentIndex == 2?  AppColor.primaryColor : Colors.transparent,
                              width: 2
                          ),
                        ),
                        child: Column(
                          children: [
                            Stack(
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFFF6600),
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(16..r),
                                      topLeft: Radius.circular(16..r),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      SvgPicture.asset('${iconPath}crown.svg'),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Text17(
                                            text: 'Premium Plan',
                                            color: AppColor.white,
                                          ),
                                          RichText(
                                            text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                      text: '\$29.99 ',
                                                      style: TextStyle(
                                                          color: AppColor.white,
                                                          fontSize: 20..sp,
                                                          fontWeight: FontWeight.w600
                                                      )
                                                  ),
                                                  TextSpan(
                                                      text: '/Month',
                                                      style: TextStyle(
                                                          color: AppColor.white,
                                                          fontSize: 12..sp,
                                                          fontWeight: FontWeight.w400
                                                      )
                                                  ),
                                                ]
                                            ),
                                          )
                                        ],
                                      ),
                                      SizedBox(width: 24..w,),
                                    ],
                                  ),
                                ),
                                Positioned(
                                  right: 0,
                                  top: 0,
                                  child: Container(
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                        color: Color(0xFFFBBC04),
                                        borderRadius: BorderRadius.only(
                                          topRight: Radius.circular(16..r),
                                          bottomLeft: Radius.circular(12..r),
                                        )
                                    ),
                                    child: Center(
                                      child: Text15(
                                        text: '20% Off',
                                        fontWeight: FontWeight.w400,
                                        color: AppColor.white,
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                            Container(
                              padding: EdgeInsets.only(left: 20,right: 20,top: 8,bottom: 20),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}tick.svg'),
                                      SizedBox(width: 12..w,),
                                      Text15(
                                        text: 'Highest video quality',
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF787878),
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 5..h),
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}tick.svg'),
                                      SizedBox(width: 12..w,),
                                      Expanded(
                                        child: Text15(
                                          text: 'Unlimited access to private Streams',
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xFF787878),
                                        ),
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 5..h),
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}tick.svg'),
                                      SizedBox(width: 12..w,),
                                      Text15(
                                        text: 'Multiple device streaming',
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF787878),
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 5..h),
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}tick.svg'),
                                      SizedBox(width: 12..w,),
                                      Text15(
                                        text: 'CRM features',
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF787878),
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 5..h),
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}tick.svg'),
                                      SizedBox(width: 12..w,),
                                      Expanded(
                                        child: Text15(
                                          text: 'Unlimited customer interactions',
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xFF787878),
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 40..h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      width: double.infinity,
                      height: 50..h,
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Center(
                        child: Text17(
                          text: 'Continue',
                          fontWeight: FontWeight.w500,
                          color: AppColor.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20..h),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
