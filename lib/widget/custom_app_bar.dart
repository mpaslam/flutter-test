
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:machinetestt/Utils/app_colors.dart';
import 'package:machinetestt/Utils/app_text_styles.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions; 

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      centerTitle: true,
      title: Text(title, style: AppTextStyles.heading2),
      leading: Padding(
        padding: EdgeInsets.all(8.w),
        child: InkWell(
          onTap: () => Navigator.of(context).pop(),
          borderRadius: BorderRadius.circular(100.r),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade700, width: 1.5.w),
            ),
            child:  Icon(
              Icons.arrow_back_ios_new,
              size: 18.sp,
              color: AppColors.text,
            ),
          ),
        ),
      ),
      actions: actions,
    );
  }


  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}