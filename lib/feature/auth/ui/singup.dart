import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:nn_hire_main/constant/app.colors.dart';
import 'package:nn_hire_main/feature/auth/controller/auth.controller.dart';
import 'package:nn_hire_main/feature/auth/ui/signup.head.dart';
import 'package:nn_hire_main/utils/app_button.dart';
import 'package:nn_hire_main/utils/app_text.dart';
import 'package:nn_hire_main/utils/app_text_filed.dart';
import 'package:url_launcher/url_launcher.dart';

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
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(top: 52.h, left: 16.w, right: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomSingupHead(),
                      Gap(20.h),
                      AppText(
                        title: "First Name",
                        color: Colors.black,
                        fontSize: 16.sp,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                      ),
                      AppTextField(
                        prefixIcon: Icon(Icons.person, size: 25),
                        borderRadius: 12.r,
                        textHeight: 1.4,
                        hintText: "Enter Your First Name",
                        controller: authController.nameController,
                      ),
                      Gap(13.h),
                      AppText(
                        title: "Last Name",
                        color: Colors.black,
                        fontSize: 16.sp,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                      ),
                      AppTextField(
                        prefixIcon: Icon(Icons.person, size: 25),
                        textHeight: 1.4,
                        hintText: "Enter Your Last Name",
                        controller: authController.lastNameController,
                      ),
                      Gap(13.h),
                      AppText(
                        title: "Email Address",
                        color: Colors.black,
                        fontSize: 16.sp,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                      ),
                      AppTextField(
                        prefixIcon: Icon(Icons.email, size: 25),
                        textHeight: 1.4,
                        keyBoardType: TextInputType.emailAddress,
                        hintText: "Enter Your Email",
                        controller: authController.emailController,
                      ),
                      Gap(13.h),
                      AppText(
                        title: "Mobile Number",
                        color: Colors.black,
                        fontSize: 16.sp,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                      ),
                      AppTextField(
                        prefixIcon: Icon(Icons.phone, size: 25),
                        textHeight: 1.4,
                        keyBoardType: TextInputType.phone,
                        hintText: "Enter Your Mobile Number",
                        controller: authController.mobileController,
                      ),
                      Gap(13.h),
                      AppText(
                        title: "Create Password",
                        color: Colors.black,
                        fontSize: 16.sp,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                      ),
                      Obx(
                        () => AppTextField(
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
                      Gap(13.h),
                      AppText(
                        title: "Confirm Password",
                        color: Colors.black,
                        fontSize: 16.sp,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                      ),
                      AppTextField(
                        prefixIcon: Icon(Icons.lock, size: 25),
                        maxLines: 1,
                        obscureText: true,
                        hintText: "Confirm Your Password",
                        controller: authController.conPasswordController,
                      ),
                      Gap(20.h),
                      Obx(
                        () => Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Checkbox(
                                value: authController.isConditionCheck.value,
                                onChanged: (val) {
                                  authController.isConditionCheck.value =
                                      val ?? false;
                                },
                              ),
                              Flexible(
                                child: Wrap(
                                  children: [
                                    const Text("I accept "),
                                    GestureDetector(
                                      onTap: () async {
                                        final Uri url = Uri.parse(
                                          "https://nnhire.com/terms-and-conditions",
                                        );
                                        if (await canLaunchUrl(url)) {
                                          await launchUrl(
                                            url,
                                            mode:
                                                LaunchMode.externalApplication,
                                          );
                                        }
                                      },
                                      child: const Text(
                                        "Terms & Conditions",
                                        style: TextStyle(
                                          color: Colors.blue,
                                          decoration: TextDecoration.underline,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Obx(() {
                        if (authController.isLoading.value) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else {
                          return AppButton(
                            fontHeight: 1.4,
                            color: AppColors.textLightColor,
                            onPressed: _trySignup,
                            fontWeight: FontWeight.w400,
                            fontSize: 14.sp,
                            title: "Sign Up",
                          );
                        }
                      }),
                      Gap(13.h),
                      InkWell(
                        onTap: () {
                          authController.passwordController.text = "";
                          authController.emailController.text = "";
                          authController.conPasswordController.text = "";

                          authController.nameController.text = "";
                          authController.lastNameController.text = "";
                          authController.mobileController.text = "";
                          Get.toNamed("/login");
                        },
                        child: Align(
                          alignment: Alignment.center,
                          child: AppText(
                            textAlign: TextAlign.center,
                            fontWeight: FontWeight.w400,
                            title: "Already have an account?",
                            color: Colors.black,
                            fontSize: 14.sp,
                            height: 1.2,
                          ),
                        ),
                      ),

                      Gap(20.h),
                    ],
                  ),
                  Obx(() {
                    if (authController.errorMessage.value.isNotEmpty) {}
                    return const SizedBox.shrink();
                  }),
                ],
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
