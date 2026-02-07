import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manam/Controllers/Cubit/Auth-Cubit/auth_cubit.dart';
import 'package:manam/Core/Helpers/default_background.dart';
import 'package:manam/Core/Helpers/glassed_container.dart';
import 'package:manam/Presentation/Views/Auth-Views/Register-view/Widgets/register_main_widets.dart';
import 'package:manam/Presentation/Views/Auth-Views/Register-view/Widgets/register_side_widgets.dart';
import 'package:manam/Presentation/Views/Home-Views/home_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  late final TextEditingController usernameController;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;

  @override
  void initState() {
    super.initState();
    usernameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom != 0;
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: DefaultBackground(
        body: Center(
          child: GlassedContainer(
            body: BlocConsumer<AuthCubit, AuthState>(
              listener: (context, state) async {
                if (state.success) {
                  final SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                  prefs.setBool('Logged', true);
                  if (!context.mounted) return;
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeView()),
                  );
                } else if (state.error != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '${state.error}',
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (state.loading) {
                  return const Center(child: CircularProgressIndicator());
                }
                return SingleChildScrollView(
                  padding: isKeyboardOpen
                      ? REdgeInsets.only(
                          bottom: MediaQuery.of(context).viewInsets.bottom,
                        )
                      : EdgeInsets.zero,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ...registerTextWidgets(),
                      profileImagePicker(context, state),
                      ...registerMainWidgets(
                        usernameController,
                        emailController,
                        passwordController,
                        confirmPasswordController,
                        state,
                        context,
                      ),
                      registerButtomRow(context),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
