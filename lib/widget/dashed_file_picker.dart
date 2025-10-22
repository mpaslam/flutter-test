// lib/widgets/dashed_file_picker.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:machinetestt/widget/dashed_border_painter.dart';
import 'package:path/path.dart' as p;

class DashedFilePicker extends StatelessWidget {
  final double height;
  final VoidCallback onTap;
  final File? file; 
  final String placeholderText;
  final IconData placeholderIcon;
  final String selectedTitle;
  final double placeholderIconSize;

  const DashedFilePicker({
    super.key,
    required this.height,
    required this.onTap,
    this.file,
    required this.placeholderText,
    required this.placeholderIcon,
    required this.selectedTitle,
    this.placeholderIconSize = 40.0,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomPaint(
        painter: DashedBorderPainter(color: Colors.grey.shade700, radius: 12.r),
        child: Container(
          height: height,
          width: double.infinity,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.r)),
          // Conditionally show the placeholder or the selected file view
          child: file == null
              ? _buildPlaceholder()
              : _buildFileSelected(selectedTitle, p.basename(file!.path)),
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(placeholderIcon, color: Colors.grey.shade400, size: placeholderIconSize.sp),
        SizedBox(height: 12.h),
        Text(placeholderText, style: TextStyle(color: Colors.grey.shade400, fontSize: 16.sp)),
      ],
    );
  }

  Widget _buildFileSelected(String title, String fileName) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.check_circle, color: Colors.green, size: 40.sp),
        SizedBox(height: 12.h),
        Text(title, style: TextStyle(color: Colors.white, fontSize: 16.sp)),
        SizedBox(height: 4.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: Text(
            fileName,
            style: TextStyle(color: Colors.grey.shade400, fontSize: 12.sp),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ),
      ],
    );
  }
}