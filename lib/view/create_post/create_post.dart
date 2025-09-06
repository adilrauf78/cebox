import 'package:cebox/constants/assets_path.dart';
import 'package:cebox/constants/colors.dart';
import 'package:cebox/custom_widget/custom_text.dart';
import 'package:cebox/view/bottom_navigator/bottom_navigator.dart';
import 'package:cebox/view/create_post/video_editing_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CreatePost extends StatefulWidget {
  const CreatePost({super.key});

  @override
  State<CreatePost> createState() => _CreatePostState();
}

class _CreatePostState extends State<CreatePost> {
  int currentIndex = 3;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: Column(
        children: [
          SizedBox(height: 80..h),
          Expanded(
            child: Stack(
              children: [
                Container(
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(32..r),
                      color: Color(0xFFD9D9D9),
                      image: DecorationImage(
                        image: AssetImage('${imagePath}liveimage.png'),
                        fit: BoxFit.fill,
                      )
                  ),
                ),
                Positioned(
                  top: 15,
                  right: 20,
                  left: 20,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                              onTap:(){
                                Navigator.push(context, MaterialPageRoute(builder: (context) => NavigationScreen()));
                              },
                              child: Icon(Icons.close_outlined)),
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
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 24),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          SvgPicture.asset('${iconPath}exchange.svg'),
                          SizedBox(height: 24..h,),
                          SvgPicture.asset('${iconPath}flash-off.svg'),
                          SizedBox(height: 24..h,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text15(
                                text: 'Timer',
                              ),
                              SizedBox(width: 12..w),
                              SvgPicture.asset('${iconPath}flash-off.svg'),
                            ],
                          ),
                          SizedBox(height: 24..h,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text15(
                                text: 'Ratio',
                              ),
                              SizedBox(width: 12..w),
                              SvgPicture.asset('${iconPath}arrow-expand.svg'),
                            ],
                          ),
                          SizedBox(height: 24..h,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text15(
                                text: 'Beautify',
                              ),
                              SizedBox(width: 12..w),
                              SvgPicture.asset('${iconPath}user-check.svg'),
                            ],
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                Positioned(
                  bottom: 50,
                  right: 20,
                  left: 20,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: (){
                              setState(() {
                                currentIndex = 0;
                              });
                            },
                            child: Container(
                              padding: currentIndex == 0? EdgeInsets.symmetric(horizontal: 16,vertical: 8) : EdgeInsets.zero,
                              decoration: BoxDecoration(
                                color: currentIndex == 0? AppColor.white : Colors.transparent,
                                borderRadius: BorderRadius.circular(16..r),
                              ),
                              child: Text17(
                                text:'10m',
                                color: currentIndex == 0? Color(0xFF383838)  : AppColor.text_color,
                              ),
                            ),
                          ),
                          SizedBox(width: 10..w),
                          GestureDetector(
                            onTap: (){
                              setState(() {
                                currentIndex = 1;
                              });
                            },
                            child: Container(
                              padding: currentIndex == 1? EdgeInsets.symmetric(horizontal: 16,vertical: 8) : EdgeInsets.zero,
                              decoration: BoxDecoration(
                                color: currentIndex == 1? AppColor.white : Colors.transparent,
                                borderRadius: BorderRadius.circular(16..r),
                              ),
                              child: Text17(
                                text:'10m',
                                color: currentIndex == 1? Color(0xFF383838)  : AppColor.text_color,
                              ),
                            ),
                          ),
                          SizedBox(width: 10..w),
                          GestureDetector(
                            onTap: (){
                              setState(() {
                                currentIndex = 2;
                              });
                            },
                            child: Container(
                              padding: currentIndex == 2? EdgeInsets.symmetric(horizontal: 16,vertical: 8) : EdgeInsets.zero,
                              decoration: BoxDecoration(
                                color: currentIndex == 2? AppColor.white : Colors.transparent,
                                borderRadius: BorderRadius.circular(16..r),
                              ),
                              child: Text17(
                                text:'15s',
                                color: currentIndex == 2? Color(0xFF383838)  : AppColor.text_color,
                              ),
                            ),
                          ),
                          SizedBox(width: 10..w),
                          GestureDetector(
                            onTap: (){
                              setState(() {
                                currentIndex = 3;
                              });
                            },
                            child: Container(
                              padding: currentIndex == 3? EdgeInsets.symmetric(horizontal: 16,vertical: 8) : EdgeInsets.zero,
                              decoration: BoxDecoration(
                                color: currentIndex == 3? AppColor.white : Colors.transparent,
                                borderRadius: BorderRadius.circular(16..r),
                              ),
                              child: Text17(
                                text:'PHOTO',
                                color: currentIndex == 3? Color(0xFF383838)  : AppColor.text_color,
                              ),
                            ),
                          ),
                          SizedBox(width: 10..w),
                          GestureDetector(
                            onTap: (){
                              setState(() {
                                currentIndex = 4;
                              });
                            },
                            child: Container(
                              padding: currentIndex == 4? EdgeInsets.symmetric(horizontal: 16,vertical: 8) : EdgeInsets.zero,
                              decoration: BoxDecoration(
                                color: currentIndex == 4? AppColor.white : Colors.transparent,
                                borderRadius: BorderRadius.circular(16..r),
                              ),
                              child: Text17(
                                text:'TEXT',
                                color: currentIndex == 4? Color(0xFF383838)  : AppColor.text_color,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16..h,),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 64..w,
                              height: 64..h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8..r),
                                  image: DecorationImage(
                                    image: AssetImage('${imagePath}imager.png'),
                                    fit: BoxFit.fill,
                                  )
                              ),
                            ),
                            GestureDetector(
                                onTap: (){
                                  Navigator.push(context, MaterialPageRoute(builder: (context) => VideoEditingScreen()));
                                },
                                child: SvgPicture.asset('${iconPath}pic.svg')),
                            Container(
                              width: 64..w,
                              height: 64..h,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8..r),
                                  image: DecorationImage(
                                    image: AssetImage('${imagePath}imager.png'),
                                    fit: BoxFit.fill,
                                  )
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 20..h),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text20(
                  text: 'TEMPLATES',
                  color: Colors.transparent,
                ),
                Text20(
                  text: 'POST',
                ),
                SizedBox(width: 20),
                Text20(
                  text: 'TEMPLATES',
                  color: AppColor.k0xFF999999,
                ),
              ],
            ),
          ),
          SizedBox(height: 15..h),
        ],
      ),
    );
  }
}
