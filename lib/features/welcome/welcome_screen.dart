import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_project/core/utils/app_colors.dart';
import 'package:my_project/core/widgets/custom_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 300.w,
          height: 500.h,
          decoration: BoxDecoration(
            color: AppColors.numbersCardColor.withOpacity(0.7),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                SizedBox(height: 40.h),
                Icon(
                  Icons.star_border_outlined,
                  color: AppColors.arshadColor,
                  size: 50.sp,
                ),
                Text(
                  textAlign: TextAlign.center,
                  'Welcome To Arshaad!',
                  style: TextStyle(
                    color: AppColors.arshadColor,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  textAlign: TextAlign.center,
                  'مرحبا بك في ارشاد ',
                  style: TextStyle(
                    color: AppColors.hintTextColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  textAlign: TextAlign.center,
                  'Join thousands of students who have discovered their perfect career path with our AI-powered guidance platform. Start your journey today.',
                  style: TextStyle(
                    color: AppColors.hintTextColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 50.h),
                CustomButton(
                  onPressed: () {},
                  width: 299.w,
                  height: 60.h,
                  backgroundColor: AppColors.getStartedButtonColor,
                  textColor: AppColors.whiteColor,
                  text: 'Let\'s Begin',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
