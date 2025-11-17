import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:se7ety/core/constants/app_images.dart';
import 'package:se7ety/core/utils/app_colors.dart';
import 'package:se7ety/core/utils/text_styles.dart';
import 'package:se7ety/core/widgets/elevated_button.dart';
import 'package:se7ety/core/widgets/text_form_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    var formKey = GlobalKey<FormState>();

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Padding(
              padding: const EdgeInsets.only(
                top: 10,
                right: 15,
                left: 15,
                bottom: 10,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(AppImages.logo, fit: BoxFit.cover, height: 230),
                  Gap(15),
                  Text(
                    'سجل دخول الان ك "مريض" ',
                    style: TextStyles.textStyle20.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                  Gap(20),
                  MyTextFormField(
                    hintText: 'username@gmail.com',
                    validateMessage: 'من فضلك ادخل الايميل',
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icon(Icons.email, color: AppColors.primaryColor),
                  ),
                  Gap(20),
                  MyTextFormField(
                    hintText: '******',
                    validateMessage: 'من فضلك ادخل كلمة السر',
                    controller: passwordController,
                    keyboardType: TextInputType.visiblePassword,
                    prefixIcon: Icon(Icons.lock, color: AppColors.primaryColor),
                    suffixIcon: Icon(
                      Icons.remove_red_eye,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: Text(
                        'نسيت كلمه السر ؟ ',
                        style: TextStyle(color: AppColors.darkColor),
                      ),
                    ),
                  ),
                  Gap(20),
                  MyElevatedButton(
                    onPressed: () {
                      if(formKey.currentState!.validate()) {
                        
                      }
                    },
                    text: 'تسجيل الدخول ',
                    backGroundColor: AppColors.primaryColor,
                  ),
                  Gap(30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('ليس لدى حساب ؟' , style: TextStyles.textStyle16,),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'سجل الان ',
                          style: TextStyles.textStyle16.copyWith(
                              color: AppColors.primaryColor
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
