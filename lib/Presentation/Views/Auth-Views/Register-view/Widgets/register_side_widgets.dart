import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

List<Widget> registerTextWidgets() {
  return [
    5.verticalSpace,
    Text('SignUp_Title'.tr(), style: TextStyle(fontSize: 20.sp)),
    5.verticalSpace,
  ];
}

Widget registerButtomRow(BuildContext context) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text('SignUp_Text'.tr(), style: TextStyle(fontSize: 16.sp)),
      TextButton(
        style: TextButton.styleFrom(
          padding: REdgeInsets.symmetric(horizontal: 5),
        ),
        onPressed: () {
          Navigator.pop(context);
        },
        child: Text(
          'SignUp_Tailing_Text'.tr(),
          style: TextStyle(fontSize: 16.sp),
        ),
      ),
    ],
  );
}
