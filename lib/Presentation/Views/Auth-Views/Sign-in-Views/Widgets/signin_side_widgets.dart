import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manam/Controllers/Cubit/Auth-Cubit/auth_cubit.dart';
import 'package:manam/Presentation/Views/Auth-Views/Register-view/register_view.dart';
import 'package:manam/Repository/Services/Auth-Service/auth_service.dart';

List<Widget> signinTextWidgets() => [
  10.verticalSpace,
  Text(
    'Welcome_Back'.tr(),
    style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
  ),
  10.verticalSpace,
  Icon(Icons.nights_stay_outlined, size: 100.sp, color: Colors.blueAccent),
  10.verticalSpace,
  Text('SignIn_Title'.tr(), style: TextStyle(fontSize: 24.sp)),
];

Widget signinButtomRow(BuildContext context) => Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Text('SignIn_Text'.tr(), style: TextStyle(fontSize: 16.sp)),
    TextButton(
      style: TextButton.styleFrom(
        padding: REdgeInsets.symmetric(horizontal: 5),
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BlocProvider(
              create: (context) => AuthCubit(AuthRepository(AuthService())),
              child: RegisterView(),
            ),
          ),
        );
      },
      child: Text(
        'SignIn_Tailing_Text'.tr(),
        style: TextStyle(fontSize: 16.sp),
      ),
    ),
  ],
);
