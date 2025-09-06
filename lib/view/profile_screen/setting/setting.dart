import 'package:cebox/constants/assets_path.dart';
import 'package:cebox/constants/colors.dart';
import 'package:cebox/custom_widget/custom_text.dart';
import 'package:cebox/view/profile_screen/setting/subscription/subscription.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  bool isExpanded = true;
  bool darkMode = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 55..h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                    onTap:(){
                      Navigator.pop(context);
                    },
                    child: SvgPicture.asset('${iconPath}arrowleft.svg')),
                Text20(
                  text: 'Settings and privacy',
                  color: AppColor.white,
                ),
                SvgPicture.asset('${iconPath}file.svg',color: AppColor.white,),
              ],
            ),
            SizedBox(height: 20..h),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 15..h),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 15,horizontal: 20),
                      decoration: BoxDecoration(
                          color: AppColor.backgroundColor,
                        border: Border.all(
                          color: AppColor.black.withOpacity(.25),
                        )
                      ),
                      child: Column(
                        children: [
                          Container(
                              padding:EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                        color: AppColor.black.withOpacity(.08),
                                      )
                                  )
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}generalsetting.svg'),
                                      SizedBox(width: 12..w),
                                      Text17(
                                        text: 'General setting',
                                        color: AppColor.white,
                                      )
                                    ],
                                  ),
                                  SvgPicture.asset('${iconPath}arrowright.svg'),
                                ],
                              )
                          ),
                          Container(
                              padding:EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                        color: AppColor.black.withOpacity(.08),
                                      )
                                  )
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}bell.svg'),
                                      SizedBox(width: 12..w),
                                      Text17(
                                        text: 'Notifications',
                                        color: AppColor.white,
                                      )
                                    ],
                                  ),
                                  SvgPicture.asset('${iconPath}arrowblue.svg'),
                                ],
                              )
                          ),
                          Container(
                              padding:EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                        color: AppColor.black.withOpacity(.08),
                                      )
                                  )
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}privacy.svg'),
                                      SizedBox(width: 12..w),
                                      Text17(
                                        text: 'Privacy Settings',
                                        color: AppColor.white,
                                      )
                                    ],
                                  ),
                                  SvgPicture.asset('${iconPath}arrowblue.svg'),
                                ],
                              )
                          ),
                          GestureDetector(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => Subscription()));
                            },
                            child: Container(
                                padding:EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                    border: Border(
                                        bottom: BorderSide(
                                          color: AppColor.black.withOpacity(.08),
                                        )
                                    )
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        SvgPicture.asset('${iconPath}subscription.svg'),
                                        SizedBox(width: 12..w),
                                        Text17(
                                          text: 'Subscription',
                                          color: AppColor.white,
                                        )
                                      ],
                                    ),
                                    SvgPicture.asset('${iconPath}arrowblue.svg'),
                                  ],
                                )
                            ),
                          ),
                          Container(
                              padding:EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                        color: AppColor.black.withOpacity(.08),
                                      )
                                  )
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}rules.svg'),
                                      SizedBox(width: 12..w),
                                      Text17(
                                        text: 'Rules and Terms',
                                        color: AppColor.white,
                                      )
                                    ],
                                  ),
                                  SvgPicture.asset('${iconPath}arrowblue.svg'),
                                ],
                              )
                          ),
                          Container(
                              padding:EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                        color: AppColor.black.withOpacity(.08),
                                      )
                                  )
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}contact.svg'),
                                      SizedBox(width: 12..w),
                                      Text17(
                                        text: 'Contact Support',
                                        color: AppColor.white,
                                      )
                                    ],
                                  ),
                                  SvgPicture.asset('${iconPath}arrowblue.svg'),
                                ],
                              )
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                isExpanded = !isExpanded;
                              });
                            },
                            child: Container(
                                padding:EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                    border: Border(
                                        bottom: BorderSide(
                                          color: AppColor.black.withOpacity(.08),
                                        )
                                    )
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            SvgPicture.asset('${iconPath}appearance.svg'),
                                            SizedBox(width: 12..w),
                                            Text17(
                                              text: 'Appearance',
                                              color: AppColor.white,
                                            )
                                          ],
                                        ),
                                        SvgPicture.asset(isExpanded ?'${iconPath}top.svg': '${iconPath}arrowblue.svg'),
                                      ],
                                    ),
                                    if (isExpanded)...[
                                      SizedBox(height: 5..h),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          Text17(
                                            text: 'Dark Mode',
                                            color: AppColor.white,
                                          ),
                                          SizedBox(width: 15..w),
                                          GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                darkMode = !darkMode;
                                              });
                                            },
                                            child: AnimatedContainer(
                                              duration: const Duration(milliseconds: 300),
                                              width: 50,
                                              height: 28,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(20),
                                                color: darkMode ? AppColor.secondaryColor : AppColor.white.withOpacity(.3),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 4),
                                                child: Align(
                                                  alignment: darkMode
                                                      ? Alignment.centerRight
                                                      : Alignment.centerLeft,
                                                  child: Container(
                                                    width: 20,
                                                    height: 20,
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: AppColor.white,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      )
                                    ]
                                  ],
                                )
                            ),
                          ),
                          Container(
                              padding:EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                        color: AppColor.black.withOpacity(.08),
                                      )
                                  )
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}deleteo.svg'),
                                      SizedBox(width: 12..w),
                                      Text17(
                                        text: 'Delete Account',
                                        color: AppColor.white,
                                      )
                                    ],
                                  ),
                                  SvgPicture.asset('${iconPath}arroworange.svg'),
                                ],
                              )
                          ),
                          Container(
                              padding:EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                        color: AppColor.black.withOpacity(.08),
                                      )
                                  )
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.asset('${iconPath}logouto.svg'),
                                      SizedBox(width: 12..w),
                                      Text17(
                                        text: 'Log Out',
                                        color: AppColor.white,
                                      )
                                    ],
                                  ),
                                  SvgPicture.asset('${iconPath}arroworange.svg'),
                                ],
                              )
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20..h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
