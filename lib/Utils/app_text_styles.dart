import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:machinetestt/Utils/app_colors.dart';

class AppTextStyles {
  static final TextStyle heading1 = TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.bold,
    color: AppColors.text,
  );

  static final TextStyle heading2 = TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.bold,
    color: AppColors.text,
  );

  static final TextStyle body = TextStyle(
    fontSize: 14.sp,
    color: AppColors.text,
  );

  static final TextStyle bodySecondary = TextStyle(
    fontSize: 12.sp,
    color: AppColors.textSecondary,
  );
}