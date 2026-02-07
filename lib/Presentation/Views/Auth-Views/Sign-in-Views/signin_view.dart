import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manam/Controllers/Cubit/Auth-Cubit/auth_cubit.dart';
import 'package:manam/Core/Helpers/default_background.dart';
import 'package:manam/Core/Helpers/glassed_container.dart';
import 'package:manam/Presentation/Views/Auth-Views/Sign-in-Views/Widgets/signin_main_widgets.dart';
import 'package:manam/Presentation/Views/Auth-Views/Sign-in-Views/Widgets/signin_side_widgets.dart';
import 'package:manam/Presentation/Views/Home-Views/home_view.dart';
import 'package:manam/Repository/Services/Auth-Service/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SigninView extends StatefulWidget {
  const SigninView({super.key});

  @override
  State<SigninView> createState() => _SigninViewState();
}

class _SigninViewState extends State<SigninView> {
  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isKeyBoardOpen = MediaQuery.of(context).viewInsets.bottom != 0;
    return BlocProvider(
      create: (context) => AuthCubit(AuthRepository(AuthService())),
      child: GestureDetector(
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
                    padding: isKeyBoardOpen
                        ? REdgeInsets.only(
                            bottom: MediaQuery.of(context).viewInsets.bottom,
                          )
                        : EdgeInsets.zero,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ...signinTextWidgets(),
                        ...signinMainWidgets(
                          emailController,
                          passwordController,
                          context,
                        ),
                        signinButtomRow(context),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
