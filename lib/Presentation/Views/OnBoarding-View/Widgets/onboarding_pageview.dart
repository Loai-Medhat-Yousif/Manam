import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget onboardingPageView(PageController pageController) {
  final List<String> onboardingImages = [
    'assets/images/OnBoarding1.png',
    'assets/images/OnBoarding2.png',
    'assets/images/OnBoarding3.png',
  ];

  final List<String> onboardingTexts = [
    "Onboarding_Title_1",
    "Onboarding_Title_2",
    "Onboarding_Title_3",
  ];

  final List<String> onboardingSubTexts = [
    "Onboarding_Desc_1",
    "Onboarding_Desc_2",
    "Onboarding_Desc_3",
  ];

  return PageView(
    controller: pageController,
    children: [
      for (int i = 0; i < 3; i++)
        Column(
          children: [
            Flexible(
              flex: 6,
              child: Center(
                child: Image.asset(onboardingImages[i], height: 250.h),
              ),
            ),
            Flexible(
              flex: 2,
              child: Center(
                child: Text(
                  onboardingTexts[i].tr(),
                  style: TextStyle(fontSize: 40.sp),
                ),
              ),
            ),
            Flexible(
              flex: 3,
              child: Center(
                child: Padding(
                  padding: REdgeInsetsDirectional.only(end: 100),
                  child: Text(
                    onboardingSubTexts[i].tr(),
                    style: TextStyle(fontSize: 20.sp),
                  ),
                ),
              ),
            ),
          ],
        ),
    ],
  );
}
