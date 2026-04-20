import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:my_project/core/utils/app_assets.dart';
import 'package:my_project/core/utils/app_colors.dart';
import 'package:my_project/core/widgets/custom_button.dart';
import 'package:my_project/features/get_started/widgets/app_bar_get_started.dart';
import 'package:my_project/features/get_started/widgets/custom_container.dart';
import 'package:my_project/features/get_started/widgets/custom_numbers_card.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AppBarGetStarted(),
              Padding(
                padding: const EdgeInsets.only(
                  top: 24.0,
                  left: 22.0,
                  right: 22.0,
                ).r,
                child: Column(
                  children: [
                    Center(
                      child: Text(
                        'Navigate\nYour Future',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 40.sp,
                          fontWeight: FontWeight.w800,
                          color: AppColors.arshadColor,
                        ),
                      ),
                    ),
                    Text(
                      'اكتشف مسارك المهني بثقه',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.hintTextColor,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'AI-powered career guidance platform helping students discover their perfect path to success.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.hintTextColor,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    CustomButton(
                      width: 300.w,
                      height: 50.h,
                      onPressed: () {
                        context.go('/auth');
                      },
                      backgroundColor: AppColors.getStartedButtonColor,
                      textColor: AppColors.whiteColor,
                      text: 'Get Started',
                    ),
                    SizedBox(height: 16.h),
                    CustomButton(
                      width: 300.w,
                      height: 50.h,
                      onPressed: () {},
                      backgroundColor: AppColors.watchDemoButtonTextColor
                          .withOpacity(0.3),
                      textColor: AppColors.whiteColor,
                      text: 'Watch Demo',
                    ),
                    SizedBox(height: 16.h),
                    CustomNumbersCard(number: "50K+", label: "Students Guided"),
                    CustomNumbersCard(number: "200+", label: "Career Paths"),
                    CustomNumbersCard(number: "1K+", label: "Expert Mentors"),
                    CustomNumbersCard(number: "95%", label: "Success Rate"),
                    SizedBox(height: 32.h),
                    Text(
                      textAlign: TextAlign.center,
                      'Everything You Need\nTo Succeed',
                      style: TextStyle(
                        color: AppColors.arshadColor,
                        fontSize: 26.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'كل ما تحتاجه للنجاح في مسيرتك المهنيه',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.hintTextColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    CustomContainer(
                      titleText: 'AI Career Quiz',
                      descriptionText:
                          'Take our intelligent assessment to discover careers that match your skills, interests, and personality traits.',
                      arabicText:
                          'اكتشف مسارك المهني المثالي من خلال التقييم الذكي',
                      assetName: AppAssets.frame1Icon,
                    ),
                    SizedBox(height: 20.h),
                    CustomContainer(
                      titleText: 'Personalized Roadmaps',
                      descriptionText:
                          'Get step-by-step guidance with customized learning paths tailored to your chosen career destination.',
                      arabicText: 'ارشاد خطوه بخطوه مخصص لاهدافك',
                      assetName: AppAssets.frameIcon,
                    ),
                    SizedBox(height: 20.h),
                    CustomContainer(
                      titleText: 'Expert Mentorship',
                      descriptionText:
                          'Connect with industry professionals who provide real-world insights and guidance for your journey.',
                      arabicText: 'احجز جلسات فرديه مع مطورين في المجال',
                      assetName: AppAssets.frame3Icon,
                    ),
                    SizedBox(height: 20.h),
                    CustomContainer(
                      titleText: 'AI Career Quiz',
                      descriptionText:
                          'Take our intelligent assessment to discover careers that match your skills, interests, and personality traits.',
                      arabicText:
                          'اكتشف مسارك المهني المثالي من خلال التقييم الذكي',
                      assetName: AppAssets.frame1Icon,
                    ),
                    SizedBox(height: 60.h),
                    Container(
                      width: 300.w,
                      height: 350.h,
                      decoration: BoxDecoration(
                        color: AppColors.numbersCardColor.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.08),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            Text(
                              textAlign: TextAlign.center,
                              'Ready to find\nyour path?',
                              style: TextStyle(
                                color: AppColors.arshadColor,
                                fontSize: 24.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              textAlign: TextAlign.center,
                              'Join thousands of students on their journey?',
                              style: TextStyle(
                                color: AppColors.hintTextColor,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              textAlign: TextAlign.center,
                              'انضم إلى آلاف الطلاب في رحلتهم؟',
                              style: TextStyle(
                                color: AppColors.hintTextColor,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            SizedBox(height: 50.h),
                            CustomButton(
                              onPressed: () {
                                context.go('/auth');
                              },
                              width: 299.w,
                              height: 60.h,
                              backgroundColor: AppColors.getStartedButtonColor,
                              textColor: AppColors.whiteColor,
                              text: 'Start Your Journey\nToday',
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 60.h),
                    Divider(),
                    SizedBox(height: 20.h),
                    Text(
                      '@ 2026 Arshaad. All rights reserved.',
                      style: TextStyle(
                        color: AppColors.hintTextColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
