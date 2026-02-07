import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manam/Controllers/Cubit/Auth-Cubit/auth_cubit.dart';
import 'package:manam/Core/Helpers/custom_dialog.dart';
import 'package:manam/Presentation/Views/Auth-Views/Sign-in-Views/signin_view.dart';
import 'package:manam/Presentation/Views/Setting-Views/Widgets/setting_view_main_widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Widget resetPasswordButton(
  BuildContext context,
  TextEditingController currentPasswordController,
  TextEditingController newPasswordController,
  TextEditingController confirmPasswordController,
) => TextButton(
  onPressed: () {
    resetPasswordModal(
      context,
      currentPasswordController,
      newPasswordController,
      confirmPasswordController,
    );
  },
  child: Text('Reset_Password_Title'.tr(), style: TextStyle(fontSize: 16.sp)),
);

Widget signOutButton(BuildContext context) => ElevatedButton(
  style: ElevatedButton.styleFrom(
    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
  ),
  onPressed: () {
    CustomDialog.showCustomDialog(
      context,
      "Logout_Confirmation".tr(),
      "Logout_Button".tr(),
      () async {
        context.read<AuthCubit>().logout();
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setBool('Logged', false);
        if (!context.mounted) return;
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => SigninView()),
          (route) => false,
        );
      },
    );
  },
  child: Text('Logout_Button'.tr(), style: TextStyle(fontSize: 16.sp)),
);

Widget saveChangesButton(
  BuildContext context,
  TextEditingController usernameController,
  File? selectedImage,
  bool isLoading,
) => ElevatedButton(
  style: ElevatedButton.styleFrom(
    padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 12.h),
  ),
  onPressed: () {
    final userId = Supabase.instance.client.auth.currentUser!.id;
    context.read<AuthCubit>().updateProfile(
      userId: userId,
      username: usernameController.text.trim(),
      image: selectedImage,
    );
  },
  child: isLoading
      ? CircularProgressIndicator()
      : Text('Save_Button'.tr(), style: TextStyle(fontSize: 16.sp)),
);

Widget changeLanguage(BuildContext context) => Column(
  mainAxisSize: MainAxisSize.min,
  children: [
    Text(
      'Change_Language_Title'.tr(),
      style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
    ),
    10.verticalSpace,
    ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      tileColor: context.locale.languageCode == 'en'
          ? Theme.of(context).colorScheme.primary
          : null,
      title: const Text('English'),
      onTap: () {
        context.setLocale(const Locale('en'));
        Navigator.pop(context);
      },
    ),
    ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      tileColor: context.locale.languageCode == 'ar'
          ? Theme.of(context).colorScheme.primary
          : null,
      title: const Text('العربية'),
      onTap: () {
        context.setLocale(const Locale('ar'));
        Navigator.pop(context);
      },
    ),
  ],
);
