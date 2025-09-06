import 'package:cebox/constants/assets_path.dart';
import 'package:cebox/constants/colors.dart';
import 'package:cebox/custom_widget/custom_text.dart';
import 'package:cebox/view/profile_screen/setting/setting.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int currentTab = 0;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColor.backgroundColor,
        body: Column(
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
                      child: SvgPicture.asset('${iconPath}arrowleft.svg')),
                  Text20(
                    text: 'Profile',
                  ),
                  InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Setting()));
                      },
                      child: SvgPicture.asset('${iconPath}settings.svg',color: AppColor.white,)),
                ],
              ),
            ),
            SizedBox(height: 10..h),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 20..h),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(width: 80..w),
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(50),
                                child: Image.asset(
                                  '${imagePath}image.png',
                                  width: 100,
                                  height: 100,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                bottom: 7,
                                right: 0,
                                child: SvgPicture.asset('${iconPath}imageadd.svg'),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              SvgPicture.asset('${iconPath}edit.svg'),
                              SizedBox(width: 8..w),
                              SvgPicture.asset('${iconPath}share.svg'),
                              SizedBox(width: 8..w),
                              SvgPicture.asset('${iconPath}chat.svg'),
                            ],
                          )

                        ],
                      ),
                    ),
                    SizedBox(height: 10..h),
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text20(
                            text: 'Sophia Emma',
                          ),
                          SizedBox(width: 5..w),
                          SvgPicture.asset('${iconPath}verified.svg'),
                        ],
                      ),
                    ),
                    SizedBox(height: 30..h),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 11),
                              decoration: BoxDecoration(
                                color: AppColor.text_color.withOpacity(.04),
                                borderRadius: BorderRadius.circular(12..r),
                              ),
                              child: Column(
                                children: [
                                  Text17(
                                    text: '1.2k',
                                  ),
                                  Text15(
                                    text: 'Followers',
                                    color: AppColor.text_color.withOpacity(.60),
                                  )
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 10..h),
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 11),
                              decoration: BoxDecoration(
                                color: AppColor.text_color.withOpacity(.04),
                                borderRadius: BorderRadius.circular(12..r),
                              ),
                              child: Column(
                                children: [
                                  Text17(
                                    text: '93',
                                  ),
                                  Text15(
                                    text: 'Following',
                                    color: AppColor.text_color.withOpacity(.60),
                                  )
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 10..h),
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 11),
                              decoration: BoxDecoration(
                                color: AppColor.text_color.withOpacity(.04),
                                borderRadius: BorderRadius.circular(12..r),
                              ),
                              child: Column(
                                children: [
                                  Text17(
                                    text: '00',
                                  ),
                                  Text15(
                                    text: 'Posts',
                                    color: AppColor.text_color.withOpacity(.60),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12..h),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text17(
                            text: 'Follower',
                          ),
                          Text15(
                            text: 'See all',
                            color: AppColor.text_color.withOpacity(.60),
                          )

                        ],
                      ),
                    ),
                    SizedBox(height: 10..h),
                    SizedBox(
                      height: 100,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 6,
                        padding: EdgeInsets.only(left: 20,right: 10),
                        itemBuilder: (context,index){
                          return Padding(
                            padding: const EdgeInsets.only(right: 15),
                            child: Container(
                              width: 60,
                              height: 60,
                              child: Column(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(50),
                                    child: Image.asset(
                                      '${imagePath}image.png',
                                      width: 60,
                                      height: 60,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  SizedBox(height: 5..h),
                                  Text(
                                    'Ricky',
                                    style: TextStyle(
                                        color: AppColor.text_color,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 15..sp,
                                        overflow: TextOverflow.ellipsis
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 10..h),
                    TabBar(
                      physics: NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      indicatorSize: TabBarIndicatorSize.tab,
                      labelColor: AppColor.primaryColor,
                      indicatorColor: AppColor.primaryColor,
                      dividerColor: AppColor.text_color.withOpacity(.08),
                      tabAlignment: TabAlignment.fill,
                      tabs: [
                        Tab(
                          icon: SvgPicture.asset('${iconPath}dropdown.svg',
                            color: currentTab== 0 ?AppColor.primaryColor:AppColor.text_color,
                          ),

                        ),
                        Tab(
                          icon: SvgPicture.asset('${iconPath}clapperboard.svg',
                            color: currentTab == 1 ?AppColor.primaryColor:AppColor.text_color,
                          ),
                        ),
                        Tab(
                          icon: SvgPicture.asset('${iconPath}peoplee.svg',
                            color: currentTab == 2 ?AppColor.primaryColor:AppColor.text_color,
                          ),
                        ),
                      ],
                      onTap: (index) {
                        setState(() {
                          currentTab = index;
                        });
                      },
                    ),
                    SizedBox(height: 100..h,),
                    SizedBox(
                      height: 300,
                      child: TabBarView(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset('${iconPath}frame.svg'),
                              SizedBox(height: 10..h,),
                              Text17(
                                text: 'No Posts Yet',
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset('${iconPath}frame.svg'),
                              SizedBox(height: 10..h,),
                              Text17(
                                text: 'No Posts Yet',
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset('${iconPath}frame.svg'),
                              SizedBox(height: 10..h,),
                              Text17(
                                text: 'No Posts Yet',
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
