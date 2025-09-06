import 'package:cebox/constants/assets_path.dart';
import 'package:cebox/constants/colors.dart';
import 'package:cebox/custom_widget/custom_text.dart';
import 'package:cebox/view/bottom_navigator/bottom_navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: Stack(
        children: [
          PageView(
            scrollDirection: Axis.vertical,
            children: [
            Details(),
            Details(),
            Details(),
            Details(),
            Details(),
            Details(),
            ],
          ),
          Positioned(
            top: 55,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset('${iconPath}web.svg'),
                Text15(
                  text: 'Following',
                  color: AppColor.k0xFF999999,
                ),
                Text15(
                  text: 'Mutual following',
                  color: AppColor.k0xFF999999,
                ),
                Text15(
                  text: 'For You',
                  color: AppColor.k0xFF999999,
                ),
                SvgPicture.asset('${iconPath}search.svg'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Details extends StatefulWidget {
  const Details({super.key});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  bool isFavorite = true;
  bool bookmark = true;
  @override
  Widget build(BuildContext context) {
    return Stack(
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
          bottom: 20,
          left: 20,
          right: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text20(
                        text: 'Sophia Emma',
                      ),
                      SizedBox(height: 2),
                      Text15(
                        text: 'Lorem ipsum dolor sit amet \n'
                            '#consectetur. #For you',
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      GestureDetector(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>NavigationScreen(initialTab: 4,) ));
                        },
                        child: Stack(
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
                      Container(
                        child: Column(
                          children: [
                            SvgPicture.asset('${iconPath}message.svg',color: AppColor.white.withOpacity(.8),),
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
                      SizedBox(height: 30..h),
                    ],
                  )
                ],
              ),
              SizedBox(height: 8..h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset('${iconPath}love.svg'),
                      SizedBox(width: 8..w),
                      Text15(
                        text: 'love me like you do',
                        color: AppColor.white,
                      )
                    ],
                  ),
                  Container(
                      width: 32..w,
                      height: 32..h,
                      child: Image.asset('${imagePath}naila.png')),
                ],
              )
            ],
          ),
        )
      ],
    );
  }
}
