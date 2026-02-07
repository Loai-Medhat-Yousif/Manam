import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manam/Controllers/Cubit/Auth-Cubit/auth_cubit.dart';
import 'package:manam/Core/Helpers/custom_textfield.dart';

resetPasswordModal(
  BuildContext context,
  TextEditingController currentPasswordController,
  TextEditingController newPasswordController,
  TextEditingController confirmPasswordController,
) {
  return showDialog(
    context: context,
    builder: (dialogContext) => SingleChildScrollView(
      child: AlertDialog(
        title: Text('Reset_Password_Title'.tr()),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomTextField(
              hintText: 'Current_Password_Hint'.tr(),
              passWordTestField: true,
              controller: currentPasswordController,
            ),
            20.verticalSpace,
            CustomTextField(
              hintText: 'New_Password_Hint'.tr(),
              passWordTestField: true,
              controller: newPasswordController,
            ),
            20.verticalSpace,
            CustomTextField(
              hintText: 'Confirm_New_Password_Hint'.tr(),
              passWordTestField: true,
              controller: confirmPasswordController,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text('Dialog_Cancel'.tr()),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<AuthCubit>().changePassword(
                currentPassword: currentPasswordController.text,
                newPassword: newPasswordController.text,
                confirmPassword: confirmPasswordController.text,
              );
              Navigator.pop(dialogContext);
            },
            child: Text('Reset_Password_Title'.tr()),
          ),
        ],
      ),
    ),
  );
}

List<Widget> inputsWidgets(
  BuildContext context,
  AuthState state,
  String profileimage,
  TextEditingController usernameController,
) => [
  SizedBox(
    height: 115.h,
    width: 115.w,
    child: Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.none,
      children: [
        CircleAvatar(
          backgroundImage: state.selectedImage != null
              ? FileImage(state.selectedImage!)
              : CachedNetworkImageProvider(profileimage) as ImageProvider,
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
  ),
  20.verticalSpace,
  CustomTextField(
    hintText: 'UserNameTextField_Hint'.tr(),
    passWordTestField: false,
    controller: usernameController,
  ),
];
