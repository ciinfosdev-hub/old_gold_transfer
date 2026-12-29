import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_colors.dart';

TextStyle ts(double size, {bool bold = false, Color? color}) => TextStyle(
  fontSize: size.sp,
  fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
  color: color ?? Appcolors.bodytext,
);

BoxDecoration box({Color color = Colors.white, Color? border}) => BoxDecoration(
  color: color,
  borderRadius: BorderRadius.circular(14.r),
  border: Border.all(color: border ?? const Color(0xFFE8E4D8)),
);

Widget chip(String text, Color bg, Color fg) => Container(
  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
  decoration: BoxDecoration(
      color: bg, borderRadius: BorderRadius.circular(20.r)),
  child: Text(text, style: ts(11, bold: true, color: fg)),
);
