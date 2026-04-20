import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_project/core/utils/app_colors.dart';
import 'package:my_project/core/widgets/custom_button.dart';
import 'package:my_project/features/auth/widgets/custom_text_form_field.dart';

class SignUpFields extends StatefulWidget {
  const SignUpFields({super.key});

  @override
  State<SignUpFields> createState() => _SignInFieldsState();
}

class _SignInFieldsState extends State<SignUpFields> {
  final GlobalKey<FormState> formKey = GlobalKey();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController nameController = TextEditingController();
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Full Name',
            style: TextStyle(
              color: AppColors.hintTextColor,
              fontSize: 10.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 7.h),
          CustomTextFormField(
            controller: nameController,
            prefixIcon: Icon(
              Icons.person_2_outlined,
              color: AppColors.iconFormFieldColor,
            ),
            backgroundColor: AppColors.borderColor,
            hintText: 'Abdallah Ashraf',
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your name';
              }
              return null;
            },
          ),
          SizedBox(height: 20.h),
          Text(
            'Email Address',
            style: TextStyle(
              color: AppColors.hintTextColor,
              fontSize: 10.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 7.h),
          CustomTextFormField(
            controller: emailController,
            prefixIcon: Icon(
              Icons.email_outlined,
              color: AppColors.iconFormFieldColor,
            ),
            backgroundColor: AppColors.borderColor,
            hintText: 'name@example.com',
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your email';
              }
              return null;
            },
          ),
          SizedBox(height: 20.h),
          Row(
            children: [
              Text(
                'Password',
                style: TextStyle(
                  color: AppColors.hintTextColor,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Spacer(),
              GestureDetector(
                onTap: () {},
                child: Text(
                  'Forgot Password?',
                  style: TextStyle(
                    color: AppColors.hintTextColor,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 7.h),
          CustomTextFormField(
            hintText: '********',
            controller: passwordController,
            prefixIcon: Icon(
              Icons.lock_outlined,
              color: AppColors.iconFormFieldColor,
            ),
            backgroundColor: AppColors.borderColor,
            isPassword: true,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your password';
              }
              return null;
            },
          ),
          SizedBox(height: 20.h),
          Text(
            'Confirm Password',
            style: TextStyle(
              color: AppColors.hintTextColor,
              fontSize: 10.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 7.h),
          CustomTextFormField(
            hintText: '********',
            controller: confirmPasswordController,
            prefixIcon: Icon(
              Icons.lock_outlined,
              color: AppColors.iconFormFieldColor,
            ),
            backgroundColor: AppColors.borderColor,
            isPassword: true,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please confirm your password';
              }
              if (value != passwordController.text) {
                return 'Passwords do not match';
              }
              return null;
            },
          ),
          SizedBox(height: 20.h),
          Row(
            children: [
              Theme(
                data: Theme.of(
                  context,
                ).copyWith(unselectedWidgetColor: AppColors.hintTextColor),
                child: Checkbox(
                  value: _isChecked,
                  onChanged: (value) {
                    setState(() {
                      _isChecked = value ?? false;
                    });
                  },
                  activeColor: AppColors.secondaryColor,
                ),
              ),
              Expanded(
                child: Expanded(
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'I agree to the ',
                          style: TextStyle(
                            color: AppColors.hintTextColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        TextSpan(
                          text: 'Terms of Service & Conditions',
                          style: TextStyle(
                            color: AppColors.secondaryColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              // Open Terms
                            },
                        ),
                        TextSpan(
                          text: ' and ',
                          style: TextStyle(
                            color: AppColors.hintTextColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        TextSpan(
                          text: 'Privacy Policy',
                          style: TextStyle(
                            color: AppColors.secondaryColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              // Open Privacy
                            },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          CustomButton(
            text: 'Create Account',
            backgroundColor: AppColors.getStartedButtonColor,
            textColor: AppColors.whiteColor,
            onPressed: () {
              if (formKey.currentState!.validate()) {}
            },
          ),
        ],
      ),
    );
  }
}
