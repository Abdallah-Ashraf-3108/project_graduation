import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:my_project/core/utils/app_colors.dart';
import 'package:my_project/core/widgets/custom_button.dart';
import 'package:my_project/features/auth/widgets/custom_text_form_field.dart';

class SignInFields extends StatefulWidget {
  const SignInFields({super.key});

  @override
  State<SignInFields> createState() => _SignInFieldsState();
}

class _SignInFieldsState extends State<SignInFields> {
  final GlobalKey<FormState> formKey = GlobalKey();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
                    color: AppColors.secondaryColor,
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
          CustomButton(
            text: 'Sign In',
            backgroundColor: AppColors.getStartedButtonColor,
            textColor: AppColors.whiteColor,
            onPressed: () {
              if (formKey.currentState!.validate()) {
                context.go('/welcome');
              }
            },
          ),
        ],
      ),
    );
  }
}
