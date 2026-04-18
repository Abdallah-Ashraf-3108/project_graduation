import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_project/core/utils/app_colors.dart';

class AppBarButtons extends StatelessWidget {
  const AppBarButtons({super.key, required this.text, this.icon, this.onTap});
  final String text;
  final Widget? icon;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: AppColors.containerBackgroundColor,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: AppColors.borderColor.withOpacity(0.5),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[?icon, SizedBox(width: 8.w)],
            Text(
              text,
              style: TextStyle(
                color: AppColors.whiteColor,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
    ;
  }
}
