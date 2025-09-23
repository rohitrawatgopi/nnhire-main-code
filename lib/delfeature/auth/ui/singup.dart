// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gap/gap.dart';
// import 'package:go_router/go_router.dart';
// import 'package:nn_hire_main/constant/app.colors.dart';
// import 'package:nn_hire_main/features/auth/cubit/auth.cubit.dart';
// import 'package:nn_hire_main/features/auth/cubit/auth.state.dart';
// import 'package:nn_hire_main/features/auth/ui/signup.head.dart';
// import 'package:nn_hire_main/utils/app_button.dart';
// import 'package:nn_hire_main/utils/app_text.dart';
// import 'package:nn_hire_main/utils/app_text_filed.dart';
// import 'package:nn_hire_main/utils/toast_message.dart';

// class SignupScreen extends StatefulWidget {
//   const SignupScreen({super.key});

//   @override
//   State<SignupScreen> createState() => _SignupScreenState();
// }

// class _SignupScreenState extends State<SignupScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _conPasswordController = TextEditingController();
//   final _nameController = TextEditingController();
//   final _lastNameController = TextEditingController();
//   final _mobileController = TextEditingController();
//   void _trySingup() {
//     FocusScope.of(context).unfocus();
//     if (_formKey.currentState!.validate()) {
//       context.read<AuthCubit>().signUp(
//         email: _emailController.text.trim(),
//         password: _passwordController.text.trim(),
//         firstName: _nameController.text.trim(),
//         lastName: _lastNameController.text.trim(),
//         phone: _mobileController.text,
//         confirmPassword: _conPasswordController.text.trim(),
//       );
//     }
//   }

//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     _nameController.dispose();
//     _conPasswordController.dispose();
//     _mobileController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         height: double.infinity,
//         width: double.infinity,

//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             end: Alignment.topCenter,
//             begin: Alignment.bottomCenter,
//             colors: [Colors.white, AppColors.appWhite],
//           ),
//         ),
//         child: BlocListener<AuthCubit, AuthState>(
//           listener: (context, state) {
//             if (state is AuthFailure) {
//               AppToast.error(state.message);
//             } else if (state is AuthSuccess) {
//               AppToast.success(state.message);

//               context.go("/login");
//             }
//           },
//           child: SingleChildScrollView(
//             child: ConstrainedBox(
//               constraints: BoxConstraints(
//                 minHeight: MediaQuery.of(
//                   context,
//                 ).size.height, // full screen height
//               ),
//               child: IntrinsicHeight(
//                 child: Form(
//                   key: _formKey,
//                   autovalidateMode: AutovalidateMode.onUnfocus,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           CustomSingupHead(),

//                           Container(
//                             padding: EdgeInsets.symmetric(horizontal: 24.w),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Gap(20.h),
//                                 AppText(
//                                   title: "First Name",
//                                   color: Colors.black,
//                                   fontSize: 16.sp,
//                                   height: 1.5,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                                 AppTextField(
//                                   textHeight: 1.4,
//                                   hintText: "enter Your FirstName",
//                                   controller: _nameController,
//                                 ),
//                                 Gap(13.h),
//                                 AppText(
//                                   title: "Last Name",
//                                   color: Colors.black,
//                                   fontSize: 16.sp,
//                                   height: 1.5,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                                 AppTextField(
//                                   textHeight: 1.4,
//                                   hintText: "enter Your LastName",
//                                   controller: _lastNameController,
//                                 ),
//                                 Gap(13.h),
//                                 AppText(
//                                   height: 1.5,
//                                   fontWeight: FontWeight.w500,
//                                   title: "email Address",
//                                   color: Colors.black,
//                                   fontSize: 16.sp,
//                                 ),
//                                 AppTextField(
//                                   textHeight: 1.4,
//                                   keyBoardType: TextInputType.emailAddress,

//                                   hintText: "enter Your Email",
//                                   controller: _emailController,
//                                 ),
//                                 Gap(13.h),
//                                 AppText(
//                                   height: 1.5,
//                                   fontWeight: FontWeight.w500,
//                                   title: "mobile Number",
//                                   color: Colors.black,
//                                   fontSize: 16.sp,
//                                 ),
//                                 AppTextField(
//                                   textHeight: 1.4,
//                                   keyBoardType: TextInputType.phone,

//                                   hintText: "enter Your Mobile Number",
//                                   controller: _mobileController,
//                                 ),
//                                 Gap(13.h),
//                                 AppText(
//                                   height: 1.5,
//                                   fontWeight: FontWeight.w500,
//                                   title: "create Password",
//                                   color: Colors.black,
//                                   fontSize: 16.sp,
//                                 ),
//                                 AppTextField(
//                                   textHeight: 1.4,
//                                   obscureText: true,
//                                   maxLines: 1,

//                                   hintText: "enter Your Password",
//                                   controller: _passwordController,
//                                 ),
//                                 Gap(13.h),
//                                 AppText(
//                                   height: 1.5,
//                                   fontWeight: FontWeight.w500,
//                                   title: "confirmed Password",
//                                   color: Colors.black,
//                                   fontSize: 16.sp,
//                                 ),
//                                 AppTextField(
//                                   maxLines: 1,
//                                   obscureText: true,

//                                   hintText: "enter YourPassword",
//                                   controller: _conPasswordController,
//                                 ),
//                               ],
//                             ),
//                           ),
//                           Gap(40.h),
//                           Center(child: AppText(title: "Terms & Privacy")),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           BlocBuilder<AuthCubit, AuthState>(
//                             builder: (context, state) {
//                               if (state is AuthLoading) {
//                                 return Center(
//                                   child: CircularProgressIndicator(),
//                                 );
//                               }
//                               return AppButton(
//                                 fontHeight: 1.4,
//                                 color: AppColors.textLightColor,
//                                 onPressed: _trySingup,
//                                 fontWeight: FontWeight.w400,
//                                 fontSize: 14.sp,

//                                 title: "sign Up",
//                               );
//                             },
//                           ),

//                           Gap(13.h),
//                           InkWell(
//                             onTap: () {
//                               context.go("/login");
//                             },
//                             child: Align(
//                               alignment: Alignment.center,
//                               child: AppText(
//                                 textAlign: TextAlign.center,
//                                 fontWeight: FontWeight.w400,
//                                 title: "Already have an account?",
//                                 color: Colors.black,
//                                 fontSize: 14.sp,
//                                 height: 1.2,
//                               ),
//                             ),
//                           ),
//                           Gap(10.h),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
