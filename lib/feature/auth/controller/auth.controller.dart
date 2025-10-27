import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nn_hire_main/data/token.hive.dart';
import 'package:nn_hire_main/feature/auth/ui/router.dart';
import 'package:nn_hire_main/repo/auth.dart';

class AuthController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final conPasswordController = TextEditingController();
  final nameController = TextEditingController();
  final lastNameController = TextEditingController();
  final mobileController = TextEditingController();

  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var successMessage = ''.obs;
  var isConditionCheck = false.obs;
  var isPasswordHidden = true.obs;
  var isConPasswordHidden = true.obs;
  // 🔹 Helper for showing snackbar
  void showSnack(String msg, {bool isError = true}) {
    Get.showSnackbar(
      GetSnackBar(
        message: msg,
        backgroundColor: isError ? Colors.red : Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> signUp() async {
    errorMessage.value = '';
    successMessage.value = '';

    final firstName = nameController.text.trim();
    final lastName = lastNameController.text.trim();
    final email = emailController.text.trim();
    final phone = mobileController.text.trim();
    final password = passwordController.text;
    final confirmPassword = conPasswordController.text;

    // 🔹 Validations
    // if (!isConditionCheck.value) {
    //   Get.snackbar(
    //     "Terms and Conditions",
    //     "Please accept the terms and conditions to proceed.",
    //     snackPosition: SnackPosition.BOTTOM,
    //     backgroundColor: Colors.red,
    //     colorText: Colors.white,
    //     duration: Duration(seconds: 3),
    //   );
    //   return;
    // }

    if (firstName.isEmpty) {
      errorMessage.value = "First name is required";
      showSnack(errorMessage.value);
      return;
    }

    if (email.isEmpty) {
      errorMessage.value = "Email is required";
      showSnack(errorMessage.value);
      return;
    }
    final emailRegex = RegExp(r'^[\w\-.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      errorMessage.value = "Invalid email format";
      showSnack(errorMessage.value);
      return;
    }
    if (phone.isEmpty) {
      errorMessage.value = "Phone number is required";
      showSnack(errorMessage.value);
      return;
    }
    if (phone.length != 10) {
      errorMessage.value = "Enter valid phone number";
      showSnack(errorMessage.value);
      return;
    }
    if (password.length < 6) {
      errorMessage.value = "Password must be at least 6 characters";
      showSnack(errorMessage.value);
      return;
    }
    if (password != confirmPassword) {
      errorMessage.value = "Password do not match";
      showSnack(errorMessage.value);
      return;
    }

    try {
      isLoading.value = true;

      final response = await AuthRepo.SignUp(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
        phone: phone,
      );

      if (response.success == true) {
        final token = response.token.toString();
        final userJson = jsonEncode(response.user);
        final userType = response.user!.userType.toString();

        await AuthLocalService.saveLoginData(
          token: token,
          userType: userType,
          userJson: userJson,
        );

        successMessage.value = "Sign up successful";
        showSnack(successMessage.value, isError: false);
        Get.toNamed(AppRoutes.login);
      } else {
        errorMessage.value = response.message.toString();
        showSnack(errorMessage.value);
      }
    } catch (e) {
      errorMessage.value = "An error occurred: ${e.toString()}";
      showSnack(errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> login() async {
    errorMessage.value = '';
    successMessage.value = '';
    isLoading.value = true;

    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty) {
      errorMessage.value = "Email is required";
      showSnack(errorMessage.value);
      isLoading.value = false;
      return;
    }
    final emailRegex = RegExp(r'^[\w\-.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      errorMessage.value = "Invalid email format";
      showSnack(errorMessage.value);
      isLoading.value = false;
      return;
    }
    if (password.isEmpty) {
      errorMessage.value = "Please enter your password";
      showSnack(errorMessage.value);
      isLoading.value = false;
      return;
    }

    try {
      final response = await AuthRepo.login(email: email, password: password);
      print(response);
      if (response.success == true) {
        final token = response.token.toString();
        final userJson = jsonEncode(response.user);
        final userType = response.user!.userType.toString();

        await AuthLocalService.saveLoginData(
          token: token,
          userType: userType,
          userJson: userJson,
        );

        successMessage.value = "Login successful";
        showSnack(successMessage.value, isError: false);
      } else {
        errorMessage.value = response.message.toString();
        showSnack(errorMessage.value);
      }
      print(response.message);
      print(response.toString());
    } catch (e) {
      print(e.toString());
      errorMessage.value = "An error occurred: ${e.toString()}";
      showSnack(errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }

  void togglePassword() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleCoPassword() {
    isConPasswordHidden.value = !isConPasswordHidden.value;
  }

  void clearMessages() {
    errorMessage.value = '';
    successMessage.value = '';
  }

  // @override
  // void onClose() {
  //   emailController.dispose();
  //   passwordController.dispose();
  //   conPasswordController.dispose();
  //   nameController.dispose();
  //   lastNameController.dispose();
  //   mobileController.dispose();
  //   super.onClose();
  // }

  void toogleConditon() {
    isConditionCheck.value = !isConditionCheck.value;
  }
}
