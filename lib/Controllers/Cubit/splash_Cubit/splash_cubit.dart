import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:manam/Presentation/Views/Auth-Views/Sign-in-Views/signin_view.dart';
import 'package:manam/Presentation/Views/Home-Views/home_view.dart';
import 'package:manam/Presentation/Views/OnBoarding-View/onboarding_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashCubit extends Cubit<void> {
  SplashCubit() : super(null);

  splashNavigate(context) {
    Future.delayed(const Duration(seconds: 3), () async {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final bool? onboardingCompleted = prefs.getBool('onboarding_completed');
      final bool? loggedIn = prefs.getBool('Logged');
      if (onboardingCompleted == false || onboardingCompleted == null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const OnboardingView()),
        );
      } else if (onboardingCompleted == true && loggedIn == false ||
          loggedIn == null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const SigninView()),
        );
      } else if (loggedIn == true) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeView()),
        );
      }
    });
  }
}
