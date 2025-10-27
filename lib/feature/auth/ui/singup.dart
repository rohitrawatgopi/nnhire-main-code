import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:nn_hire_main/feature/auth/controller/auth.controller.dart';
import 'package:nn_hire_main/feature/auth/ui/router.dart';
import 'package:nn_hire_main/feature/auth/ui/signup.head.dart';
import 'package:nn_hire_main/utils/app_button.dart';
import 'package:nn_hire_main/utils/app_text.dart';
import 'package:nn_hire_main/utils/app_text_filed.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({Key? key}) : super(key: key);

  final AuthController authController = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle(statusBarColor: Colors.transparent),
      child: SafeArea(
        top: false,

        child: Scaffold(
          backgroundColor: Color(0xFFE8F8FF),
          body: SingleChildScrollView(
            child: Container(
              child: Padding(
                padding: EdgeInsets.only(top: 116.h, left: 16.w, right: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomSingupHead(),
                    Gap(32.h),

                    Container(
                      height: 40.h,
                      width: 358,
                      decoration: BoxDecoration(
                        color: Color(0xFFECEDF9),
                        border: Border.all(color: Color(0xFFD9D9D9)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/images/google.png",
                            height: 20.h,
                            width: 20.w,
                          ),

                          AppText(
                            title: "  Continue with Google",
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                    ),

                    Gap(25.h),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Divider(
                            height: 1,
                            thickness: 1,
                            color: Color.fromARGB(255, 96, 96, 96),
                          ),
                        ),

                        AppText(
                          title: "  or continue with  ",
                          color: Color(0xFF3f3f3f),
                        ),
                        Expanded(
                          child: Divider(
                            height: 1,
                            thickness: 1,
                            color: Color.fromARGB(255, 96, 96, 96),
                          ),
                        ),
                      ],
                    ),

                    AppText(
                      title: "Full Name",
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                    AppTextField(
                      height: 40,
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 12,
                      ),
                      controller: authController.nameController,
                    ),
                    Gap(16.h),

                    AppText(
                      title: "Email",
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                    AppTextField(
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 12,
                      ),
                      height: 40.h,
                      width: 358.w,
                      controller: authController.emailController,
                    ),
                    Gap(16.h),
                    AppText(
                      title: "Phone Number",
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                    AppTextField(
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 12,
                      ),
                      height: 40.h,
                      width: 358.w,
                      controller: authController.mobileController,
                      keyBoardType: TextInputType.phone,
                    ),
                    Gap(16.h),
                    AppText(
                      title: "Password",
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                    Obx(
                      () => AppTextField(
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 12,
                        ),
                        surfixIcon: InkWell(
                          onTap: () => authController.togglePassword(),
                          child: authController.isPasswordHidden.value
                              ? SvgPicture.asset(
                                  "assets/images/eye_close.svg",
                                  height: 21,
                                  width: 21,
                                )
                              : SvgPicture.asset(
                                  "assets/images/eye.svg",
                                  height: 21,
                                  width: 21,
                                ), // password visible hai
                        ),
                        textHeight: 1.4,
                        obscureText: authController.isPasswordHidden.value,
                        maxLines: 1,

                        controller: authController.passwordController,
                      ),
                    ),
                    Gap(16.h),
                    AppText(
                      title: "Confirm Password",
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                    Obx(
                      () => AppTextField(
                        surfixIcon: InkWell(
                          onTap: () => authController.toggleCoPassword(),
                          child: authController.isConPasswordHidden.value
                              ? SvgPicture.asset(
                                  "assets/images/eye_close.svg",
                                  height: 21,
                                  width: 21,
                                )
                              : SvgPicture.asset(
                                  "assets/images/eye.svg",
                                  height: 21,
                                  width: 21,
                                ), // password visible hai
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 12,
                        ),
                        obscureText: authController.isConPasswordHidden.value,
                        height: 40.h,
                        width: 358.w,

                        controller: authController.conPasswordController,
                      ),
                    ),

                    Gap(20.h),

                    Obx(() {
                      if (authController.isLoading.value) {
                        return Center(
                          child: SpinKitCircle(
                            color: Colors.blue, // or your theme color
                            size: 50.0,
                          ),
                        );
                      } else {
                        return AppButton(
                          fontHeight: 1.4,

                          onPressed: _trySignup,
                          fontWeight: FontWeight.w400,
                          fontSize: 16.sp,
                          title: "Sign Up",
                        );
                      }
                    }),
                    Gap(24.h),
                    InkWell(
                      onTap: () {
                        authController.passwordController.text = "";
                        authController.emailController.text = "";
                        Get.offAllNamed(AppRoutes.login);
                      },
                      child: SizedBox(
                        height: 32.h,

                        child: Align(
                          alignment: Alignment.center,
                          child: ReqAppText(
                            title2: "Log In",
                            fontSize2: 12.sp,

                            fontWeight1: FontWeight.w500,
                            fontWeight2: FontWeight.w500,
                            textAlign: TextAlign.center,
                            color2: Color(0xFF1657E8),
                            title: "Already have an account?  ",

                            fontSize: 12.sp,
                          ),
                        ),
                      ),
                    ),
                    Gap(20.h),

                    Obx(() {
                      if (authController.successMessage.value.isNotEmpty) {
                        Future.microtask(() {
                          Get.offAndToNamed(AppRoutes.home);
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
        ),
      ),
    );
  }

  void _trySignup() {
    FocusManager.instance.primaryFocus?.unfocus();
    authController.signUp();
  }
}
