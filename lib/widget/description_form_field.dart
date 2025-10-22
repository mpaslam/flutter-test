

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:machinetestt/Utils/app_colors.dart';
import 'package:machinetestt/Utils/app_text_styles.dart';

class DescriptionFormField extends StatelessWidget {
  final TextEditingController controller;

  const DescriptionFormField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Add Description', style: AppTextStyles.heading2.copyWith(fontSize: 18.sp)),
        SizedBox(height: 12.h),
        TextField(
          controller: controller,
          maxLines: 5,
          style: AppTextStyles.body.copyWith(height: 1.5),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey.withValues( alpha: .1),
            hintText: 'Type your description here...',
            hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14.sp),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.grey.shade800),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }
}