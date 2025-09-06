import 'package:cebox/constants/assets_path.dart';
import 'package:cebox/constants/colors.dart';
import 'package:cebox/custom_widget/custom_text.dart';
import 'package:cebox/view/bottom_navigator/bottom_navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PostVideoScreen extends StatelessWidget {
  const PostVideoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.text_color,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 55),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                    onTap:(){
                      Navigator.pop(context);
                    },
                    child: SvgPicture.asset('${iconPath}arrowleft.svg',color: AppColor.black,)),
                Text20(
                  text: 'Post',
                  color: AppColor.k0xFF333333,
                ),
                SizedBox(width: 24..w),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 20..h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: TextField(
                            maxLines: 6,
                            decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                    )
                                ),
                                enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                    )
                                ),
                                filled: true,
                                fillColor: Colors.transparent,
                                hintText: 'Add description...',
                                hintStyle: TextStyle(
                                  color: AppColor.k0xFF787878,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15..sp,
                                )
                            ),
                          ),
                        ),
                        SizedBox(width: 10..w),
                        Container(
                          width: 160..w,
                          height: 180..h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16..r),
                            image: DecorationImage(
                              image: AssetImage('${imagePath}liveimage.png'),
                              fit: BoxFit.scaleDown,
                            ),
                            color: Color(0xFFD9D9D9),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24..h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                          decoration: BoxDecoration(
                            color: Color(0xFF383838).withOpacity(.16),
                            borderRadius: BorderRadius.circular(4..r),
                          ),
                          child: Center(
                            child: Text15(
                              text: '#For you',
                              color: Color(0xFF383838),
                            ),
                          ),
                        ),
                        SizedBox(width: 16..w),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                          decoration: BoxDecoration(
                            color: Color(0xFF383838).withOpacity(.16),
                            borderRadius: BorderRadius.circular(4..r),
                          ),
                          child: Center(
                            child: Text15(
                              text: '@Mention',
                              color: Color(0xFF383838),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16..h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset('${iconPath}location.svg'),
                            SizedBox(width: 4..w),
                            Text15(
                              text: 'Location',
                              fontWeight: FontWeight.w400,
                              color: AppColor.k0xFF333333,
                            )
                          ],
                        ),
                        SvgPicture.asset('${iconPath}arrowrightt.svg'),
                      ],
                    ),
                    SizedBox(height: 16..h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                          decoration: BoxDecoration(
                            color: Color(0xFF383838).withOpacity(.16),
                            borderRadius: BorderRadius.circular(4..r),
                          ),
                          child: Center(
                            child: Text15(
                              text: 'New work',
                              color: Color(0xFF383838),
                            ),
                          ),
                        ),
                        SizedBox(width: 16..w),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                          decoration: BoxDecoration(
                            color: Color(0xFF383838).withOpacity(.16),
                            borderRadius: BorderRadius.circular(4..r),
                          ),
                          child: Center(
                            child: Text15(
                              text: 'Folorida',
                              color: Color(0xFF383838),
                            ),
                          ),
                        ),
                        SizedBox(width: 16..w),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                          decoration: BoxDecoration(
                            color: Color(0xFF383838).withOpacity(.16),
                            borderRadius: BorderRadius.circular(4..r),
                          ),
                          child: Center(
                            child: Text15(
                              text: 'U.S.A',
                              color: Color(0xFF383838),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16..h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset('${iconPath}addd.svg'),
                            SizedBox(width: 4..w),
                            Text15(
                              text: 'Add link',
                              fontWeight: FontWeight.w400,
                              color: AppColor.k0xFF333333,
                            )
                          ],
                        ),
                        SvgPicture.asset('${iconPath}arrowrightt.svg'),
                      ],
                    ),
                    SizedBox(height: 16..h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset('${iconPath}public.svg'),
                            SizedBox(width: 4..w),
                            Text15(
                              text: 'Everyone can view this post',
                              fontWeight: FontWeight.w400,
                              color: AppColor.k0xFF333333,
                            )
                          ],
                        ),
                        SvgPicture.asset('${iconPath}arrowrightt.svg'),
                      ],
                    ),
                    SizedBox(height: 16..h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset('${iconPath}more.svg'),
                            SizedBox(width: 4..w),
                            Text15(
                              text: 'More options',
                              fontWeight: FontWeight.w400,
                              color: AppColor.k0xFF333333,
                            )
                          ],
                        ),
                        SvgPicture.asset('${iconPath}arrowrightt.svg'),
                      ],
                    ),
                    SizedBox(height: 16..h),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 45..h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100..r),
                        color: Color(0xFF383838).withOpacity(.16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset('${iconPath}draft.svg'),
                          SizedBox(width: 8..w),
                          Text17(
                            text: 'Draft',
                            color: AppColor.k0xFF333333,
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 17..w),
                  Expanded(
                    child: GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => NavigationScreen()));
                      },
                      child: Container(
                        height: 45..h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100..r),
                          color: AppColor.primaryColor,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset('${iconPath}upload.svg'),
                            SizedBox(width: 8..w),
                            Text17(
                              text: 'Post',
                              color: AppColor.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
