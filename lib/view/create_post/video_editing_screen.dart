import 'package:cebox/constants/assets_path.dart';
import 'package:cebox/constants/colors.dart';
import 'package:cebox/custom_widget/custom_text.dart';
import 'package:cebox/view/create_post/post_video_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class VideoEditingScreen extends StatelessWidget {
  const VideoEditingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD9D9D9),
      body: Stack(
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('${imagePath}liveimage.png'),
                  fit: BoxFit.cover,
                )
            ),
          ),
          Positioned(
            top: 55,
            left: 20,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                        onTap:(){
                          Navigator.pop(context);
                        },
                        child: SvgPicture.asset('${iconPath}arrowleft.svg')),
                    Container(
                      padding:EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColor.k0xFF787878,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset('${iconPath}music.svg'),
                          SizedBox(width: 8..w),
                          Text17(
                            text: 'Add sound',
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 24),
                  ],
                ),
                Column(
                  children: [
                    SvgPicture.asset('${iconPath}sharem.svg'),
                    SizedBox(height: 16..h,),
                    SvgPicture.asset('${iconPath}rotation.svg'),
                    SizedBox(height: 16..h,),
                    SvgPicture.asset('${iconPath}settingm.svg'),
                    SizedBox(height: 16..h,),
                    SvgPicture.asset('${iconPath}video-play.svg'),
                    SizedBox(height: 16..h,),
                    SvgPicture.asset('${iconPath}clipboard.svg'),
                    SizedBox(height: 16..h,),
                    SvgPicture.asset('${iconPath}gallary.svg'),
                    SizedBox(height: 16..h,),
                    SvgPicture.asset('${iconPath}lightbulb.svg'),
                    SizedBox(height: 16..h,),
                    SvgPicture.asset('${iconPath}add-square.svg'),
                    SizedBox(height: 16..h,),
                    SvgPicture.asset('${iconPath}arrow-down.svg'),
                  ],
                )
              ],
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 20,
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
                        Image.asset('${imagePath}your.png'),
                        SizedBox(width: 8..w),
                        Text17(
                          text: 'Your Story',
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
                      Navigator.push(context, MaterialPageRoute(builder: (context) => PostVideoScreen()));
                    },
                    child: Container(
                      height: 45..h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100..r),
                        color: AppColor.primaryColor,
                      ),
                      child: Center(
                        child: Text17(
                          text: 'Next',
                          color: AppColor.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            )
          )
        ],
      ),
    );
  }
}
