import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manam/Controllers/Cubit/Auth-Cubit/auth_cubit.dart';
import 'package:manam/Core/Helpers/custom_textfield.dart';

List<Widget> signinMainWidgets(
  TextEditingController emailController,
  TextEditingController passwordController,
  BuildContext context,
) => [
  20.verticalSpace,
  CustomTextField(
    hintText: 'EmailTextField_Hint'.tr(),
    passWordTestField: false,
    controller: emailController,
  ),
  20.verticalSpace,
  CustomTextField(
    hintText: 'PasswordTextField_Hint'.tr(),
    passWordTestField: true,
    controller: passwordController,
  ),
  20.verticalSpace,
  ElevatedButton(
    style: ElevatedButton.styleFrom(
      padding: REdgeInsets.symmetric(horizontal: 80.0, vertical: 12.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
    ),
    onPressed: () {
      final email = emailController.text.trim();
      final password = passwordController.text.trim();
      context.read<AuthCubit>().signIn(email, password);
    },
    child: Text('Login_Button'.tr(), style: TextStyle(fontSize: 18.sp)),
  ),
];
