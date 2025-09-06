import 'package:cebox/constants/assets_path.dart';
import 'package:cebox/constants/colors.dart';
import 'package:cebox/custom_widget/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LiveScreen extends StatefulWidget {
  const LiveScreen({super.key});

  @override
  State<LiveScreen> createState() => _LiveScreenState();
}

class _LiveScreenState extends State<LiveScreen> {
  bool isFavorite = true;
  bool bookmark = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                    onTap:(){
                      Navigator.pop(context);
                    },
                    child: SvgPicture.asset('${iconPath}arrowleft.svg')),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset('${iconPath}reddot.svg'),
                        SizedBox(width: 4..w),
                        Text(
                          'Live',
                          style: TextStyle(
                            color: Color(0xFFFF3D00),
                            fontSize: 24..sp,
                            fontWeight: FontWeight.w600
                          ),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        SvgPicture.asset('${iconPath}eye.svg'),
                        SizedBox(width: 4..w),
                        Text15(
                          text: '1.2k Watching',
                          fontWeight: FontWeight.w500,
                          color: AppColor.white,
                        )
                      ],
                    ),
                  ],
                )
              ],
            ),
          ),
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          ListView.builder(
                            itemCount:4,
                            shrinkWrap: true,
                            padding: EdgeInsets.zero,
                            scrollDirection: Axis.vertical,
                            itemBuilder: (context,index){
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Row(
                                  children: [
                                    Container(
                                        padding: EdgeInsets.symmetric(vertical: 5),
                                        child: Row(
                                          children: [
                                            Container(
                                                width: 32..w,
                                                height: 32..h,
                                                child: Image.asset('${imagePath}naila.png')),
                                            SizedBox(width: 8..w),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text15(
                                                  text: 'Nalli',
                                                ),
                                                Text(
                                                  'Your voice is so attractive!',
                                                  style: TextStyle(
                                                    color: AppColor.white,
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 12..sp,
                                                  ),
                                                )
                                              ],
                                            ),
                                          ],
                                        )),
                                  ],
                                ),
                              );
                            },
                          ),
                          SizedBox(height: 15..h),
                          Row(
                            children: [
                              Stack(
                                children: [
                                  Container(
                                      width: 40..w,
                                      height: 40..h,
                                      child: Image.asset('${imagePath}image.png')),
                                  Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: SvgPicture.asset('${iconPath}add.svg'))
                                ],
                              ),
                              SizedBox(width: 8..w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text15(
                                    text: 'Sophia Emma',
                                  ),
                                  Text(
                                    '2.3k Followers',
                                    style: TextStyle(
                                      color: AppColor.white.withOpacity(.6),
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12..sp,
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        GestureDetector(
                          onTap: (){
                            setState(() {
                              isFavorite = !isFavorite;
                            });
                          },
                          child: Container(
                            child: Column(
                              children: [
                                Icon(isFavorite ?Icons.favorite_border_outlined : Icons.favorite,
                                color: isFavorite ?AppColor.white.withOpacity(.8) : Colors.red,
                                ),
                                SizedBox(height: 2),
                                Text(
                                  '123',
                                  style: TextStyle(
                                    color: AppColor.white.withOpacity(.8),
                                    fontSize: 12..sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 15..h),
                        GestureDetector(
                          onTap: (){
                            setState(() {
                              isFavorite = !isFavorite;
                            });
                          },
                          child: Container(
                            child: Column(
                              children: [
                                SvgPicture.asset('${iconPath}share1.svg'),
                                SizedBox(height: 2),
                                Text(
                                  '123',
                                  style: TextStyle(
                                    color: AppColor.white.withOpacity(.8),
                                    fontSize: 12..sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 15..h),
                        GestureDetector(
                          onTap: (){
                            setState(() {
                              bookmark = !bookmark;
                            });
                          },
                          child: Container(
                            child: Column(
                              children: [
                                Icon(bookmark ?Icons.bookmark_outline_outlined : Icons.bookmark,
                                  color: bookmark ?AppColor.white.withOpacity(.8) : Colors.white,
                                ),
                                SizedBox(height: 2),
                                Text(
                                  '123',
                                  style: TextStyle(
                                    color: AppColor.white.withOpacity(.8),
                                    fontSize: 12..sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 24..h),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 50..h,
                        child: TextField(
                          decoration: InputDecoration(
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(100..r),
                                borderSide: BorderSide(
                                    color: Colors.transparent
                                )
                            ),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(100..r),
                                borderSide: BorderSide(
                                    color: Colors.transparent
                                )
                            ),
                            filled: true,
                            fillColor: Color(0xFF494949),
                            hintText: 'Comment',
                            hintStyle: TextStyle(
                              color: AppColor.text_color,
                              fontWeight: FontWeight.w500,
                              fontSize: 17..sp,
                            ),
                            suffixIcon: Transform.scale(
                              scale: .7,
                              child: SvgPicture.asset('${iconPath}send.svg'),
                            ),
                            prefixIcon: Transform.scale(
                              scale: .5,
                              child: SvgPicture.asset('${iconPath}cameraa.svg',color: AppColor.text_color,),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 15..w),
                    Container(
                      width: 50..w,
                      height: 50..h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF494949),
                      ),
                      child: Center(
                          child: SvgPicture.asset('${iconPath}streamgift.svg',)),
                    )
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
