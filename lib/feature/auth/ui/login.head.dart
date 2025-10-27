import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:nn_hire_main/utils/app_text.dart';

class CustomLoginHeaad extends StatelessWidget {
  const CustomLoginHeaad({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52.h,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            textAlign: TextAlign.center,
            height: 1,
            title: "Welcome back to NNHire 👋",
            letterSpacing: 0,
            fontSize: 23.sp,

            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          Gap(5.h),

          AppText(
            fontWeight: FontWeight.w500,
            title: "Log in to explore personalized jobs and hiring tools.",
            height: 1.1,
            color: Colors.black,
            fontSize: 14.sp,
            letterSpacing: 0,
          ),
        ],
      ),
    );
  }
}
