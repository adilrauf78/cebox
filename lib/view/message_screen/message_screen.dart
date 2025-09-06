import 'package:cebox/constants/assets_path.dart';
import 'package:cebox/constants/colors.dart';
import 'package:cebox/custom_widget/custom_text.dart';
import 'package:cebox/view/message_screen/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  List<Map<String, dynamic>> items =[
    {'path' : 'assets/icons/imageadd.svg',},
    {'path' : 'assets/icons/dot.svg',},
    {'path' : 'assets/icons/dot.svg',},
    {'path' : 'assets/icons/grey.svg',},
    {'path' : 'assets/icons/grey.svg',},
    {'path' : 'assets/icons/grey.svg',},
    {'path' : 'assets/icons/grey.svg',},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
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
                    child: SvgPicture.asset('${iconPath}arrowleft.svg')),
                Text20(
                  text: 'Inbox',
                ),
                SvgPicture.asset('${iconPath}search.svg',),
              ],
            ),
          ),
          SizedBox(height: 20..h),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 15..h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text17(
                      text: 'Friends',
                    ),
                  ),
                  SizedBox(height: 12..h),
                  SizedBox(
                    height: 80..h,
                    child: ListView.builder(
                      itemCount: items.length,
                      padding: EdgeInsets.only(left: 20,right: 5),
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context,index){
                        return Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: Column(
                            children: [
                              Stack(
                                children: [
                                  Container(
                                    height: 60..h,
                                    width: 60..w,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(color: AppColor.primaryColor,width: 2),
                                        image: DecorationImage(image: AssetImage('${imagePath}luiz.png'),
                                            fit: BoxFit.fill
                                        )
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: SvgPicture.asset(items[index]['path']),
                                  )
                                ],
                              ),
                              Text(
                                'Luiz',
                                style: TextStyle(
                                  color: AppColor.text_color,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12..sp,
                                  overflow: TextOverflow.ellipsis
                                ),
                              )
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 12..h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text17(
                      text: 'Today’s Message',
                    ),
                  ),
                  SizedBox(height: 5..h),
                  ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    scrollDirection: Axis.vertical,
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    shrinkWrap: true,
                    itemCount: 2,
                    itemBuilder: (context,index){
                      return GestureDetector(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>Messages()));
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 15),
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    height: 50..h,
                                    width: 50..w,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(color: AppColor.primaryColor,width: 2),
                                        image: DecorationImage(image: AssetImage('${imagePath}luiz.png'),
                                            fit: BoxFit.fill
                                        )
                                    ),
                                  ),
                                  SizedBox(width: 15..w),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text17(
                                        text: 'Ariana',
                                        fontWeight: FontWeight.w400,
                                      ),
                                      Row(
                                        children: [
                                          SvgPicture.asset('${iconPath}export.svg'),
                                          SizedBox(width: 5..w),
                                          Text15(
                                            text: 'Nice to meet you,',
                                            fontWeight: FontWeight.w400,
                                          )
                                        ],
                                      )
                                    ],
                                  )
                                ],
                              ),
                              Column(
                                children: [
                                  Text15(
                                    text: '7:09 pm',
                                    fontSize: 12..sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  SizedBox(height: 9,),
                                  SvgPicture.asset('${iconPath}doubletick.svg'),
                                ],
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 8..h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text17(
                      text: 'Yesterday',
                    ),
                  ),
                  SizedBox(height: 8..h),
                  ListView.builder(
                    scrollDirection: Axis.vertical,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    shrinkWrap: true,
                    itemCount: 7,
                    itemBuilder: (context,index){
                      return GestureDetector(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>Messages()));
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 15),
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    height: 50..h,
                                    width: 50..w,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(color: AppColor.primaryColor,width: 2),
                                        image: DecorationImage(image: AssetImage('${imagePath}luiz.png'),
                                            fit: BoxFit.fill
                                        )
                                    ),
                                  ),
                                  SizedBox(width: 15..w),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text17(
                                        text: 'Ken',
                                        fontWeight: FontWeight.w400,
                                      ),
                                      Row(
                                        children: [
                                          SvgPicture.asset('${iconPath}export.svg'),
                                          SizedBox(width: 5..w),
                                          Text15(
                                            text: 'Nice to meet you,',
                                            fontWeight: FontWeight.w400,
                                          )
                                        ],
                                      )
                                    ],
                                  )
                                ],
                              ),
                              Column(
                                children: [
                                  Text15(
                                    text: '7:09 pm',
                                    fontSize: 12..sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  SizedBox(height: 9,),
                                  SvgPicture.asset('${iconPath}doubletick.svg'),
                                ],
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              )
            ),
          ),
        ],
      ),
    );
  }
}
