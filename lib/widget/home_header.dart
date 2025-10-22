

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:machinetestt/Utils/app_text_styles.dart'; 

class HomeHeader extends StatelessWidget {
  
  final VoidCallback onProfileTap;

  const HomeHeader({
    super.key,
    required this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hello Maria', style: AppTextStyles.heading1),
              SizedBox(height: 4.h),
              Text(
                'Welcome back to Section',
                style: AppTextStyles.body.copyWith(color: Colors.grey.shade400),
              ),
            ],
          ),
          GestureDetector(
            onTap: onProfileTap, 
            child:  CircleAvatar(
              radius: 25.r,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=5'),
            ),
          ),
        ],
      ),
    );
  }
}