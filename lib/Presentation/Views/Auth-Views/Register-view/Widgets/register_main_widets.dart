import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manam/Controllers/Cubit/Auth-Cubit/auth_cubit.dart';
import 'package:manam/Core/Helpers/custom_textfield.dart';

List<Widget> registerMainWidgets(
  TextEditingController usernameController,
  TextEditingController emailController,
  TextEditingController passwordController,
  TextEditingController confirmPasswordController,
  AuthState state,
  BuildContext context,
) => [
  10.verticalSpace,
  CustomTextField(
    hintText: "UserNameTextField_Hint".tr(),
    passWordTestField: false,
    controller: usernameController,
  ),
  10.verticalSpace,
  CustomTextField(
    hintText: "EmailTextField_Hint".tr(),
    passWordTestField: false,
    controller: emailController,
  ),
  10.verticalSpace,
  CustomTextField(
    hintText: "PasswordTextField_Hint".tr(),
    passWordTestField: true,
    controller: passwordController,
  ),
  10.verticalSpace,
  CustomTextField(
    hintText: "ConfirmPasswordTextField_Hint".tr(),
    passWordTestField: true,
    controller: confirmPasswordController,
  ),
  20.verticalSpace,
  ElevatedButton(
    style: ElevatedButton.styleFrom(
      padding: REdgeInsets.symmetric(horizontal: 80.0, vertical: 12.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
    ),
    onPressed: () {
      context.read<AuthCubit>().signUp(
        username: usernameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
        confirmPassword: confirmPasswordController.text,
        image: state.selectedImage,
      );
    },
    child: Text('SignUp_Button'.tr(), style: TextStyle(fontSize: 18.sp)),
  ),
];

Widget profileImagePicker(BuildContext context, AuthState state) => SizedBox(
  height: 115.h,
  width: 115.w,
  child: Stack(
    fit: StackFit.expand,
    clipBehavior: Clip.none,
    children: [
      if (state.selectedImage != null)
        CircleAvatar(backgroundImage: FileImage(state.selectedImage!))
      else
        const CircleAvatar(
          backgroundImage: AssetImage('assets/images/DefaultImage.png'),
        ),
      Positioned(
        right: -16,
        bottom: 0,
        child: SizedBox(
          height: 46,
          width: 46,
          child: TextButton(
            style: TextButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50.r),
                side: const BorderSide(),
              ),
            ),
            onPressed: () {
              context.read<AuthCubit>().pickImageFromGallery();
            },
            child: Icon(
              Icons.camera_alt_outlined,
              size: 18.sp,
              color: Colors.white,
            ),
          ),
        ),
      ),
    ],
  ),
);
