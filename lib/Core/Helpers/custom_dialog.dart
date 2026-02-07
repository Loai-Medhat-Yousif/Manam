import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CustomDialog {
  static Future<void> showCustomDialog(
    BuildContext context,
    String message,
    String title,
    VoidCallback? onOkPress,
  ) async {
    await AwesomeDialog(
      context: context,
      dialogType: DialogType.noHeader,
      animType: AnimType.scale,
      title: title,
      desc: message,
      btnOkOnPress: onOkPress,
      btnOkText: 'Dialog_OK'.tr(),
      btnCancelOnPress: () {},
      btnCancelText: 'Dialog_Cancel'.tr(),
    ).show();
  }
}
