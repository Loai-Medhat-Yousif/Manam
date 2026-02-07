import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:manam/Controllers/Cubit/splash_Cubit/splash_cubit.dart';
import 'package:manam/Core/Helpers/default_background.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashCubit()..splashNavigate(context),
      child: BlocBuilder<SplashCubit, void>(
        builder: (_, _) {
          return DefaultBackground(
            body: Center(child: Image.asset("assets/images/NoBgLogo.png")),
          );
        },
      ),
    );
  }
}
