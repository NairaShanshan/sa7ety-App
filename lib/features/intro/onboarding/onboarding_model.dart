

import '../../../core/constants/app_images.dart';

class OnBoardingModel {

  String image ;
  String title ;
  String description ;

 OnBoardingModel ({
    required this.image ,
   required this.title,
   required this.description
}) ;


}

List<OnBoardingModel> onboarding = [
  OnBoardingModel(
      image: AppImages.onBoarding1SvG ,
      title: 'ابحث عن دكتور متخصص' ,
      description: 'اكتشف مجموعه واسعه من الاطباء الخبراء والمتخصصين فى مختلف المجالات'
  ) ,
  OnBoardingModel(
      image: AppImages.onBoarding2SvG ,
      title: 'سهوله الحجز ' ,
      description: 'احجز المواعيد بضغطه زرار فى اى وقت وفى اى مكان '
  ) ,
  OnBoardingModel(
      image: AppImages.onBoarding3SvG ,
      title: 'امن وسرى ' ,
      description: 'كن مطمئنًا لأن خصوصيتك وأمانك هما أهم أولوياتنا.'
  ) ,


] ;