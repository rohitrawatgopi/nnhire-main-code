import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:nn_hire_main/constant/app.colors.dart';
import 'package:nn_hire_main/constant/app.text.dart';
import 'package:nn_hire_main/feature/auth/controller/auth.controller.dart';
import 'package:nn_hire_main/feature/auth/ui/login.head.dart';
import 'package:nn_hire_main/feature/auth/ui/router.dart';
import 'package:nn_hire_main/utils/app_button.dart';
import 'package:nn_hire_main/utils/app_text.dart';
import 'package:nn_hire_main/utils/app_text_filed.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  AuthController authController = Get.put(AuthController());
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle(statusBarColor: Colors.transparent),
      child: SafeArea(
        top: false,
        child: Scaffold(
          body: Padding(
            padding: EdgeInsets.only(top: 72.h, left: 16.w, right: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomLoginHeaad(),
                Gap(20.h),
                AppText(
                  title: "Email",
                  color: Colors.black,
                  fontSize: 16.sp,
                  height: 1.5,
                  fontWeight: FontWeight.w500,
                ),
                AppTextField(
                  prefixIcon: Icon(Icons.mail, size: 25),
                  textHeight: 1.4,
                  hintText: "Enter Your  Email",
                  controller: authController.emailController,
                ),
                Gap(20.h),
                AppText(
                  title: "Password",
                  color: Colors.black,
                  fontSize: 16.sp,
                  height: 1.5,
                  fontWeight: FontWeight.w500,
                ),
                Obx(
                  () => AppTextField(
                    prefixIcon: Icon(Icons.lock, size: 25),
                    surfixIcon: InkWell(
                      onTap: () => authController.togglePassword(),
                      child: authController.isPasswordHidden.value
                          ? Icon(
                              Icons.visibility_off,
                              size: 25,
                            ) // password hidden hai
                          : Icon(
                              Icons.visibility,
                              size: 25,
                            ), // password visible hai
                    ),
                    textHeight: 1.4,
                    obscureText: authController.isPasswordHidden.value,
                    maxLines: 1,
                    hintText: "Enter Your Password",
                    controller: authController.passwordController,
                  ),
                ),
                Spacer(),
                Obx(() {
                  if (authController.isLoading.value) {
                    return Center(child: CircularProgressIndicator());
                  } else {
                    return AppButton(
                      fontHeight: 1.4,
                      color: AppColors.textLightColor,
                      onPressed: _login,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                      title: "Login",
                    );
                  }
                }),
                InkWell(
                  onTap: () {
                    authController.passwordController.text = "";
                    authController.emailController.text = "";
                    Get.toNamed(AppRoutes.signup);
                  },
                  child: Align(
                    alignment: Alignment.center,
                    child: AppText(
                      textAlign: TextAlign.center,
                      fontWeight: FontWeight.w400,
                      title: AppString.Donthaveanaccount,
                      color: Colors.black,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                Gap(10.h),

                Obx(() {
                  if (authController.successMessage.value.isNotEmpty) {
                    Future.microtask(() {
                      Get.toNamed(AppRoutes.home);
                    });
                    authController.successMessage.value =
                        ''; // reset karna zaruri hai
                  }
                  return const SizedBox.shrink();
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _login() {
    authController.login();
  }
}
