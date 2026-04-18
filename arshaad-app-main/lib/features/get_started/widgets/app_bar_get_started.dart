import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_project/core/utils/app_colors.dart';
import 'package:my_project/features/get_started/widgets/app_bar_buttons.dart';

class AppBarGetStarted extends StatelessWidget {
  const AppBarGetStarted({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color.fromARGB(255, 13, 30, 70), Color(0xFF0F1A3A)],
        ),
        // borderRadius: BorderRadius.only(
        //   topLeft: Radius.circular(16.r),
        //   topRight: Radius.circular(16.r),
        // ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border(
          bottom: BorderSide(
            width: 0.5,
            color: AppColors.secondaryColor.withOpacity(0.3),
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Row(
          children: [
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Arshaad',
                    style: TextStyle(
                      color: AppColors.arshadColor,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: ' | ',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.5),
                      fontSize: 18.sp,
                    ),
                  ),
                  TextSpan(
                    text: 'أرشاد',
                    style: TextStyle(
                      color: AppColors.arshadColor,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Row(
              children: [
                // Language Button
                AppBarButtons(
                  onTap: () {},
                  icon: Icon(
                    Icons.language_rounded,
                    size: 18.sp,
                    color: AppColors.whiteColor,
                  ),
                  text: 'EN',
                ),
                SizedBox(width: 12.w),
                // Sign In Button
                AppBarButtons(onTap: () {}, text: 'Sign In'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
