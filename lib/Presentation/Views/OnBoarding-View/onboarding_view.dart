import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manam/Core/Helpers/default_background.dart';
import 'package:manam/Presentation/Views/Auth-Views/Sign-in-Views/signin_view.dart';
import 'package:manam/Presentation/Views/OnBoarding-View/Widgets/onboarding_pageview.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final PageController pageController = PageController();

    return DefaultBackground(
      body: Padding(
        padding: REdgeInsets.symmetric(horizontal: 20),
        child: Stack(
          children: [
            onboardingPageView(pageController),
            Align(
              alignment: AlignmentDirectional.bottomEnd,
              child: Padding(
                padding: REdgeInsets.only(bottom: 70, right: 10),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(
                      side: BorderSide(color: Colors.blueAccent),
                    ),
                    padding: REdgeInsets.all(20),
                  ),
                  onPressed: () async {
                    final SharedPreferences prefs =
                        await SharedPreferences.getInstance();
                    if (!context.mounted) return;
                    if (pageController.page! < 2) {
                      pageController.nextPage(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeIn,
                      );
                    } else {
                      prefs.setBool('onboarding_completed', true);
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => SigninView()),
                      );
                    }
                  },
                  child: Icon(Icons.arrow_forward_ios, size: 30.sp),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
