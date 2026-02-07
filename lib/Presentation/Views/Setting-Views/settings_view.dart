import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manam/Controllers/Cubit/Auth-Cubit/auth_cubit.dart';
import 'package:manam/Core/Helpers/default_background.dart';
import 'package:manam/Core/Helpers/glassed_container.dart';
import 'package:manam/Presentation/Views/Setting-Views/Widgets/setting_view_buttons_widgets.dart';
import 'package:manam/Presentation/Views/Setting-Views/Widgets/setting_view_main_widgets.dart';

class SettingsView extends StatefulWidget {
  final String username;
  final String email;
  final String profileimage;
  const SettingsView({
    super.key,
    required this.username,
    required this.email,
    required this.profileimage,
  });

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  late final TextEditingController usernameController;
  late final TextEditingController currentPasswordController;
  late final TextEditingController newPasswordController;
  late final TextEditingController confirmPasswordController;

  @override
  void initState() {
    super.initState();
    usernameController = TextEditingController(text: widget.username);
    currentPasswordController = TextEditingController();
    newPasswordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    usernameController.dispose();
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: DefaultBackground(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            10.verticalSpace,
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back, size: 30.r),
              ),
            ),
            BlocConsumer<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state.success) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Suceess_Profile_Updated'.tr())),
                  );
                  Future.delayed(Duration(milliseconds: 500), () {
                    if (context.mounted) {
                      Navigator.pop(context, true);
                    }
                  });
                }
                if (state.error != null) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.error!)));
                }
              },
              builder: (context, state) {
                return GlassedContainer(
                  body: Column(
                    children: [
                      ...inputsWidgets(
                        context,
                        state,
                        widget.profileimage,
                        usernameController,
                      ),
                      20.verticalSpace,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          resetPasswordButton(
                            context,
                            currentPasswordController,
                            newPasswordController,
                            confirmPasswordController,
                          ),
                          signOutButton(context),
                        ],
                      ),
                      15.verticalSpace,
                      saveChangesButton(
                        context,
                        usernameController,
                        state.selectedImage,
                        state.loading,
                      ),
                      15.verticalSpace,
                      changeLanguage(context),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
