import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:se7ety/core/constants/app_images.dart';
import 'package:se7ety/core/routes/navigations.dart';
import 'package:se7ety/core/routes/routes.dart';
import 'package:se7ety/core/utils/app_colors.dart';
import 'package:se7ety/core/utils/text_styles.dart';
import 'package:se7ety/core/widgets/elevated_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            AppImages.welcome,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          PositionedDirectional(
            top: 100,
            start: 25,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'اهلا بيك ',
                  style: TextStyles.textStyle20.copyWith(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w800
                  ),
                ),
                Gap(10),
                Text(
                  'سجل واحجز عند دكتورك وانت فى البيت ',
                  style: TextStyles.textStyle20.copyWith(
                    color: AppColors.darkColor,
                  ),
                ),

              ],
            ),
          ),
          PositionedDirectional(
            bottom: 80,
            start: 25,
            end: 25,
            child: Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: .3),
                    blurRadius: 15,
                    offset: const Offset(5, 5),
                  )
                ],
                color: AppColors.primaryColor.withValues(alpha: .5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Text(
                    'سجل دلوقتى ك ',
                    style: TextStyles.textStyle18.copyWith(
                      color: AppColors.accentColor,
                    ),
                  ),
                  Gap(10),
                  MyElevatedButton(
                    onPressed: () {},
                    text: 'دكتور ',
                    backGroundColor: AppColors.accentColor,
                    textColor: AppColors.darkColor,
                  ),
                  Gap(5),
                  MyElevatedButton(
                    onPressed: () {
                      pushTo(context, Routes.login) ;
                    },
                    text: 'مريض ',
                    backGroundColor: AppColors.accentColor,
                    textColor: AppColors.darkColor,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
