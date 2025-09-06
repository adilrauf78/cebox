import 'package:cebox/constants/assets_path.dart';
import 'package:cebox/constants/colors.dart';
import 'package:cebox/custom_widget/custom_text.dart';
import 'package:cebox/view/profile_screen/setting/setting.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';


class Messages extends StatelessWidget {
  const Messages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                      text: 'Message',
                    ),
                    GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Setting()));
                      },
                        child: SvgPicture.asset('${iconPath}settings.svg',color: AppColor.white,)
                    ),
                  ],
                ),
                SizedBox(height: 20..h),
                Expanded(
                  child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 50..h),
                          ListView.builder(
                            shrinkWrap: true,
                            itemCount: 2,
                            physics: NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.zero,
                            itemBuilder: (context,index){
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 20),
                                child: Column(
                                  children: [
                                    Container(
                                      width: MediaQuery.of(context).size.width*.82,
                                      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 12),
                                      decoration: BoxDecoration(
                                          color: AppColor.primaryColor,
                                          borderRadius: BorderRadius.only(
                                            topRight: Radius.circular(16..r),
                                            topLeft: Radius.circular(16..r),
                                            bottomRight: Radius.circular(16..r),
                                          )
                                      ),
                                      child: Text(
                                        'Lorem ipsum dolor sit amet consectet. Aliquam in id '
                                            'quis fermentum cursus orci consectetur mus quis.',
                                        style: TextStyle(
                                            color: AppColor.text_color,
                                            fontSize: 15..sp,
                                            fontWeight: FontWeight.w500
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 20..h),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Container(
                                          width: MediaQuery.of(context).size.width*.82,
                                          padding: EdgeInsets.symmetric(horizontal: 10,vertical: 12),
                                          decoration: BoxDecoration(
                                              color: AppColor.text_color,
                                              borderRadius: BorderRadius.only(
                                                topRight: Radius.circular(16..r),
                                                topLeft: Radius.circular(16..r),
                                                bottomLeft: Radius.circular(16..r),
                                              )
                                          ),
                                          child: Text(
                                            'Lorem ipsum dolor sit amet consectet. Aliquam in id '
                                                'quis fermentum cursus orci consectetur mus quis.',
                                            style: TextStyle(
                                                color: AppColor.k0xFF333333,
                                                fontSize: 15..sp,
                                                fontWeight: FontWeight.w500
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              );
                          }
                          )
                        ],
                      )
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 20,
            left: 20,
            bottom: 0,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.only(bottom: 10,top: 10),
              decoration: BoxDecoration(
                color: AppColor.backgroundColor,
              ),
              child: Container(
                width: double.infinity,
                height: 50..h,
                child: TextField(
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100..r),
                      borderSide: BorderSide(
                        color: AppColor.white
                      )
                    ),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100..r),
                        borderSide: BorderSide(
                            color: AppColor.white
                        )
                    ),
                    filled: true,
                    fillColor: AppColor.text_color,
                    hintText: 'Write Message',
                    hintStyle: TextStyle(
                      color: AppColor.k0xFF999999,
                      fontWeight: FontWeight.w500,
                      fontSize: 17..sp,
                    ),
                    suffixIcon: Transform.scale(
                        scale: .7,
                        child: SvgPicture.asset('${iconPath}send.svg'),
                    ),
                    prefixIcon: Transform.scale(
                      scale: .5,
                      child: SvgPicture.asset('${iconPath}cameraa.svg'),
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
