import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:nn_hire_main/utils/app_text.dart';

class CustomSingupHead extends StatelessWidget {
  const CustomSingupHead({super.key});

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
            title: "Create your NNHire account",
            letterSpacing: 0,
            fontSize: 23.sp,

            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          Gap(5.h),

          AppText(
            fontWeight: FontWeight.w500,
            title: "Continue your journey toward your next opportunity",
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
