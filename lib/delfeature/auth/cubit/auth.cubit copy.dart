// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:nn_hire_main/data/token.hive.dart';
// import 'package:nn_hire_main/features/auth/cubit/auth.state.dart';
// import 'package:nn_hire_main/network/response_model.dart';
// import 'package:nn_hire_main/repo/auth.dart';
// import 'package:nn_hire_main/utils/dio.erro.dart';

// class AuthCubit extends Cubit<AuthState> {
//   bool isSSecure = true;
//   AuthCubit() : super(AuthInitial()) {
//     emit(AuthShowDilog());
//   }

//   Future<void> signIn(String email, String password) async {
//     emit(AuthLoading());
//     try {
//       // Email validation
//       final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
//       if (!emailRegex.hasMatch(email.trim())) {
//         return emit(AuthFailure('Invalid email format'));
//       }

//       // Password validation
//       if (password.trim().length < 6) {
//         return emit(AuthFailure('Password must be at least 6 characters long'));
//       }

//       // API Call
//       final ResponseModel response = await AuthRepo.login(
//         email: email.trim(),
//         password: password.trim(),
//       );

//       if (response.success == true) {
//         String token = response.token.toString();
//         String userType = response.user!.userType.toString();
//         String userJson = jsonEncode(response.user);
//         await AuthLocalService.saveLoginData(
//           token: token,
//           userType: userType,
//           userJson: userJson,
//         );

//         emit(
//           AuthSuccess(
//             message: "Login Successfully",
//             token: token,
//             userType: userType,
//             userJson: userJson,
//           ),
//         );
//       } else {
//         emit(AuthFailure(response.message.toString()));
//       }
//     } catch (e) {
//       print(e.toString());
//       emit(AuthFailure(e.toString()));
//     }
//   }

//   Future<void> signUp({
//     required String email,
//     required String password,
//     required String confirmPassword,
//     required String firstName,
//     required String phone,
//     required String lastName,
//   }) async {
//     emit(AuthLoading());
//     try {
//       // Email validation
//       final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
//       if (!emailRegex.hasMatch(email)) {
//         return emit(AuthFailure('Invalid email format'));
//       }

//       // Password validation
//       if (password.length < 6) {
//         return emit(AuthFailure('Password must be at least 6 characters long'));
//       }
//       if (password != confirmPassword) {
//         return emit(AuthFailure('Password and Confirm Password do not match'));
//       }

//       // First name validation
//       if (firstName.isEmpty) {
//         return emit(AuthFailure('First name is required'));
//       }

//       // Last name validation
//       if (lastName.isEmpty) {
//         return emit(AuthFailure('Last name is required'));
//       }

//       // Phone validation
//       if (phone.isEmpty) {
//         return emit(AuthFailure('Phone number is required'));
//       }
//       if (phone.length < 10) {
//         return emit(AuthFailure('Phone number must be at least 10 digits'));
//       }

//       // API Call
//       final ResponseModel response = await AuthRepo.SignUp(
//         firstName: firstName,
//         lastName: lastName,
//         password: password,
//         phone: phone,
//         email: email,
//       );

//       debugPrint("✅ Signup Response: ${response.toString()}");

//       if (response.success == true) {
//         emit(
//           AuthSuccess(
//             message:
//                 "You have signed up successfully. Please log in to continue.",
//             token: response.token ?? "",
//             userType: response.user?.userType ?? "",
//             userJson: jsonEncode(response.user),
//           ),
//         );
//       } else {
//         emit(AuthFailure(response.message));
//       }
//     } catch (e) {
//       final errorMessage = DioErrorHandler.getErrorMessage(e);
//       print(e.toString());
//       emit(AuthFailure(errorMessage));
//     }
//   }

//   void toggleSecure() {
//     isSSecure = !isSSecure;
//     emit(PasswordVisibilityChanged(isSSecure));
//   }
// }
