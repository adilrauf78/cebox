import 'package:cebox/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Button extends StatelessWidget {
  final String text;
  final Color? color;
  final Color? border;
  final Color? backgroundColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  const Button({super.key,
    required this.text,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.border, this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 50..h,
      decoration: BoxDecoration(
        color: backgroundColor?? AppColor.primaryColor,
        borderRadius: BorderRadius.circular(12..r),
        border: Border.all(
          color: border?? Colors.transparent,
        )
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: color?? AppColor.text_color,
            fontSize: fontSize?? 17..sp,
            fontWeight: fontWeight?? FontWeight.w500,
          ),
        ),
      ),
    );
  }
}