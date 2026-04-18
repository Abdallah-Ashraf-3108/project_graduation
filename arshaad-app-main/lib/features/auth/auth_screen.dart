import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_project/core/utils/app_assets.dart';
import 'package:my_project/core/utils/app_colors.dart';
import 'package:my_project/core/widgets/custom_button.dart';
import 'package:my_project/features/auth/widgets/sign_in_fields.dart';
import 'package:my_project/features/auth/widgets/sign_up_fields.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isSignIn = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 360.w,
          height: 700.h,
          decoration: BoxDecoration(
            color: AppColors.numbersCardColor.withOpacity(0.7),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          alignment: Alignment.center,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(
                top: 33,
                right: 33,
                left: 33,
                bottom: 33,
              ).r,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 33).r,
                    child: Text(
                      _isSignIn ? 'Welcome Back' : 'Create Account',
                      style: TextStyle(
                        fontSize: 30.sp,
                        fontWeight: FontWeight.w800,
                        color: AppColors.secondaryColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    _isSignIn ? 'مرحباً بعودتك' : 'انشاء حساب جديد',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.hintTextColor,
                    ),
                  ),
                  SizedBox(height: 40.h),
                  // Switch Toggle
                  Container(
                    width: double.infinity,
                    height: 50.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.r),
                      color: AppColors.switchColor,
                    ),
                    child: Stack(
                      children: [
                        // Animated background slider
                        AnimatedPositioned(
                          duration: const Duration(milliseconds: 100),
                          curve: Curves.easeInOut,
                          left: _isSignIn ? 4.w : null,
                          right: !_isSignIn ? 4.w : null,
                          child: Container(
                            width: 170.w,
                            height: 42.h,
                            decoration: BoxDecoration(
                              color: AppColors.getStartedButtonColor,
                              borderRadius: BorderRadius.circular(25.r),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                          ),
                        ),
                        // Tap areas and text
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _isSignIn = true;
                                  });
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  child: Text(
                                    'Sign In',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: _isSignIn
                                          ? AppColors.whiteColor
                                          : Colors.white.withOpacity(0.5),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _isSignIn = false;
                                  });
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  child: Text(
                                    'Sign Up',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: !_isSignIn
                                          ? AppColors.whiteColor
                                          : Colors.white.withOpacity(0.5),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24.h),
                  CustomButton(
                    text: 'Continue with Google',
                    icon: Image.asset(AppAssets.googleIcon),
                    textColor: Colors.black,
                    backgroundColor: AppColors.whiteColor,
                    onPressed: () {},
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: AppColors.borderColor,
                          thickness: 1,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        child: Text(
                          "OR",
                          style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          color: AppColors.borderColor,
                          thickness: 1,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 40.h),
                  _isSignIn ? SignInFields() : SignUpFields(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Text(
                  //   'Sign In',
                  //   style: TextStyle(
                  //     fontSize: 14.sp,
                  //     fontWeight: FontWeight.w600,
                  //     color: _isSignIn
                  //         ? AppColors.secondaryColor
                  //         : Colors.white.withOpacity(0.5),
                  //   ),
                  // ),
                  // SizedBox(width: 8.w),
                  // GestureDetector(
                  //   onTap: () {
                  //     setState(() {
                  //       _isSignIn = !_isSignIn;
                  //     });
                  //   },
                  //   child: Container(
                  //     width: 50.w,
                  //     height: 26.h,
                  //     decoration: BoxDecoration(
                  //       color: AppColors.primaryColor.withOpacity(0.3),
                  //       borderRadius: BorderRadius.circular(13.r),
                  //       border: Border.all(color: AppColors.borderColor),
                  //     ),
                  //     child: Stack(
                  //       children: [
                  //         AnimatedPositioned(
                  //           duration: const Duration(milliseconds: 200),
                  //           curve: Curves.easeInOut,
                  //           left: _isSignIn ? 2.w : 26.w,
                  //           top: 2.h,
                  //           child: Container(
                  //             width: 20.w,
                  //             height: 20.h,
                  //             decoration: BoxDecoration(
                  //               color: AppColors.secondaryColor,
                  //               borderRadius: BorderRadius.circular(10.r),
                  //             ),
                  //           ),
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                  // ),
                  // SizedBox(width: 8.w),
                  // Text(
                  //   'Sign Up',
                  //   style: TextStyle(
                  //     fontSize: 14.sp,
                  //     fontWeight: FontWeight.w600,
                  //     color: !_isSignIn
                  //         ? AppColors.secondaryColor
                  //         : Colors.white.withOpacity(0.5),
                  //   ),
                  // ),
                  