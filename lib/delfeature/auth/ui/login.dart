// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gap/gap.dart';
// import 'package:go_router/go_router.dart';
// import 'package:nn_hire_main/constant/app.colors.dart';
// import 'package:nn_hire_main/constant/app.text.dart';
// import 'package:nn_hire_main/features/auth/cubit/auth.cubit.dart';
// import 'package:nn_hire_main/features/auth/cubit/auth.state.dart';
// import 'package:nn_hire_main/features/auth/ui/login.head.dart';
// import 'package:nn_hire_main/utils/app_button.dart';
// import 'package:nn_hire_main/utils/app_text.dart';
// import 'package:nn_hire_main/utils/app_text_filed.dart';
// import 'package:nn_hire_main/utils/toast_message.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _emailMobileController = TextEditingController();
//   final _passwordController = TextEditingController();

//   void _tryLogin() {
//     FocusScope.of(context).unfocus();
//     if (_formKey.currentState!.validate()) {
//       context.read<AuthCubit>().signIn(
//         _emailMobileController.text.trim(),
//         _passwordController.text.trim(),
//       );
//     }
//   }

//   @override
//   void dispose() {
//     _emailMobileController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnnotatedRegion(
//       value: SystemUiOverlayStyle(statusBarColor: Colors.transparent),
//       child: Scaffold(
//         body: Container(
//           height: double.infinity,
//           width: double.infinity,
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               end: Alignment.topCenter,
//               begin: Alignment.bottomCenter,
//               colors: [Colors.white, AppColors.appWhite],
//             ),
//           ),
//           child: BlocListener<AuthCubit, AuthState>(
//             listener: (context, state) {
//               if (state is AuthFailure) {
//                 AppToast.error(state.message);
//               } else if (state is AuthSuccess) {
//                 AppToast.success(state.message);

//                 context.go(
//                   "/home",
//                   extra: {
//                     "token": state.token,
//                     "userType": state.userType,
//                     "userJson": state.userJson,
//                   },
//                 );
//               }
//             },
//             child: BlocBuilder<AuthCubit, AuthState>(
//               builder: (context, state) {
//                 return SingleChildScrollView(
//                   child: ConstrainedBox(
//                     constraints: BoxConstraints(
//                       minHeight: MediaQuery.of(
//                         context,
//                       ).size.height, // full screen height
//                     ),
//                     child: IntrinsicHeight(
//                       child: Form(
//                         key: _formKey,
//                         autovalidateMode: AutovalidateMode.onUnfocus,
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             SizedBox(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Gap(72.h),
//                                   CustomLoginHeaad(),

//                                   Container(
//                                     padding: EdgeInsets.only(
//                                       left: 24.w,
//                                       right: 24.w,
//                                       top: 24.h,
//                                     ),
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.start,
//                                       children: [
//                                         AppText(
//                                           fontWeight: FontWeight.w500,
//                                           title: AppString.email,
//                                           color: Colors.black,
//                                           fontSize: 16.sp,
//                                           height: 1.5,
//                                         ),
//                                         AppTextField(
//                                           controller: _emailMobileController,
//                                           hintText: AppString.Enteryouremail,
//                                         ),

//                                         Gap(13),
//                                         AppText(
//                                           title: AppString.password,
//                                           color: Colors.black,
//                                           fontSize: 16.sp,
//                                           fontWeight: FontWeight.w500,
//                                           height: 1.5,
//                                         ),
//                                         BlocBuilder<AuthCubit, AuthState>(
//                                           builder: (context, state) {
//                                             final cubit = context
//                                                 .read<AuthCubit>();

//                                             return AppTextField(
//                                               controller: _passwordController,
//                                               hintText:
//                                                   AppString.enterYourPassword,
//                                               obscureText: cubit.isSSecure,
//                                               surfixIcon: InkWell(
//                                                 onTap: () =>
//                                                     cubit.toggleSecure(),

//                                                 child: Icon(
//                                                   size: 18.w,
//                                                   cubit.isSSecure
//                                                       ? Icons.visibility_off
//                                                       : Icons.visibility,
//                                                 ),
//                                               ),
//                                             );
//                                           },
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Column(
//                               mainAxisAlignment: MainAxisAlignment.spaceAround,
//                               children: [
//                                 BlocBuilder<AuthCubit, AuthState>(
//                                   builder: (context, state) {
//                                     if (state is AuthLoading) {
//                                       return Center(
//                                         child: CircularProgressIndicator(),
//                                       );
//                                     }
//                                     return AppButton(
//                                       color: AppColors.textLightColor,
//                                       onPressed: _tryLogin,
//                                       title: AppString.Login,
//                                     );
//                                   },
//                                 ),

//                                 Gap(13.h),
//                                 InkWell(
//                                   onTap: () {
//                                     context.go("/signup");
//                                   },
//                                   child: Align(
//                                     alignment: Alignment.center,
//                                     child: AppText(
//                                       textAlign: TextAlign.center,
//                                       fontWeight: FontWeight.w400,
//                                       title: AppString.Donthaveanaccount,
//                                       color: Colors.black,
//                                       fontSize: 14.sp,
//                                     ),
//                                   ),
//                                 ),
//                                 Gap(10.h),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
