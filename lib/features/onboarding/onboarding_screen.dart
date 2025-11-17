import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import 'package:se7ety/core/utils/app_colors.dart';
import 'package:se7ety/core/utils/text_styles.dart';
import 'package:se7ety/core/widgets/elevated_button.dart';
import 'package:se7ety/features/onboarding/onboarding_model.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../core/routes/navigations.dart';
import '../../core/routes/routes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final pageViewController = PageController();

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          if (currentIndex != 2)
            TextButton(
              onPressed: () {
                pushReplacementTo(context, Routes.welcome);
              },
              child: Text(
                'تخطى',
                style: TextStyles.textStyle20.copyWith(
                  color: AppColors.primaryColor,
                ),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: pageViewController,
                itemCount: onboarding.length,
                onPageChanged: (int index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Spacer(),
                      SvgPicture.asset(onboarding[index].image ,width: MediaQuery.sizeOf(context).width * 0.8,),
                      Spacer(),
                      Text(
                        onboarding[index].title,
                        style: TextStyles.textStyle18.copyWith(
                          color: AppColors.primaryColor,
                        ),
                      ),
                      Gap(20),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          onboarding[index].description,
                          style: TextStyles.textStyle16,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Spacer(flex: 3),
                    ],
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                height: 60,
                padding: const EdgeInsets.symmetric(horizontal: 20 ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SmoothPageIndicator(
                      controller: pageViewController,
                      count: onboarding.length,
                      effect: SwapEffect(activeDotColor: AppColors.primaryColor),
                    ),
                    if (currentIndex == 2)
                      MyElevatedButton(
                        height: 40,
                        width: 100,
                        onPressed: () {
                          pushReplacementTo(context, Routes.welcome);
                        },
                        text: 'هيا بنا ',
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
