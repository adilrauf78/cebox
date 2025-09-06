import 'package:cebox/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Text15 extends StatelessWidget {
  final String text;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  const Text15({super.key,
    required this.text,
    this.color,
    this.fontSize,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
          color: color?? AppColor.text_color,
          fontSize: fontSize?? 15..sp,
          fontWeight: fontWeight?? FontWeight.w500,
          overflow: TextOverflow.ellipsis
      ),
    );
  }
}

class Text17 extends StatelessWidget {
  final String text;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  const Text17({super.key,
    required this.text,
    this.color,
    this.fontSize,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
          color: color?? AppColor.text_color,
          fontSize: fontSize?? 17..sp,
          fontWeight: fontWeight?? FontWeight.w500,
      ),
    );
  }
}

class Text20 extends StatelessWidget {
  final String text;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  const Text20({super.key,
    required this.text,
    this.color,
    this.fontSize,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
          color: color?? AppColor.text_color,
          fontSize: fontSize?? 20..sp,
          fontWeight: fontWeight?? FontWeight.w600,
      ),
    );
  }
}