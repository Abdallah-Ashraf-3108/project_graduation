import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_project/core/utils/app_colors.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    super.key,
    required this.assetName,
    required this.titleText,
    required this.descriptionText,
    required this.arabicText,
  });
  final String assetName;
  final String titleText;
  final String descriptionText;
  final String arabicText;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300.w,
      height: 270.h,
      decoration: BoxDecoration(
        color: AppColors.numbersCardColor.withOpacity(0.7),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: Color(0xff8B5CF6),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: SvgPicture.asset(
                assetName,
                width: 20.w,
                height: 20.h,
                fit: BoxFit.scaleDown,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              titleText,
              style: TextStyle(
                fontSize: 16.sp,
                color: AppColors.whiteColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              descriptionText,
              style: TextStyle(fontSize: 14.sp, color: AppColors.hintTextColor),
            ),
            SizedBox(height: 16.h),
            Text(
              arabicText,
              style: TextStyle(fontSize: 14.sp, color: AppColors.hintTextColor),
            ),
          ],
        ),
      ),
    );
  }
}
