import 'package:flutter/material.dart';
import 'package:plant_care_pre_release/constants.dart';
import 'package:plant_care_pre_release/core/local/cache_helper.dart';
import 'package:plant_care_pre_release/core/utils/styles.dart';
import 'package:plant_care_pre_release/core/widgets/custom_button.dart';
import 'package:plant_care_pre_release/features/auth/presentation/views/sign_up_view.dart';
import 'package:plant_care_pre_release/features/on_boarding/presentation/views/widgets/on_boarding_page_indicator.dart';
import 'package:plant_care_pre_release/generated/l10n.dart';

import '../../../../../generated/assets.dart';
import '../../../data/models/on_boarding_info_model.dart';

class OnBoardingViewBody extends StatelessWidget {
  const OnBoardingViewBody(
      {super.key, required this.pageController});

  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    List<OnBoardingInfoModel> controller = [

      OnBoardingInfoModel(image: Assets.imagesOnBoarding1,title: S.of(context).First_pic),
      OnBoardingInfoModel(image: Assets.imagesOnBoarding2,title: S.of(context).sec_pic),
      OnBoardingInfoModel(image: Assets.imagesOnBoarding3,title: S.of(context).third_pic),
      OnBoardingInfoModel(image: Assets.imagesOnBoarding4,title: S.of(context).fourth_pic),
    ];

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 435,
          child: PageView.builder(
              itemCount: controller.length,
              controller: pageController,
              itemBuilder: (context, index) {
              return Column(
                  children: [
                    Image.asset(controller[index].image),
                    const SizedBox(
                      height: 50,
                    ),
                    Text(controller[index].title,style: Styles.styleBold24.copyWith(color: Colors.white),textAlign: TextAlign.center,)
                  ],
                );
              }),
        ),
        const SizedBox(
          height: 50,
        ),
        OnBoardingPageIndicator(
            pageController: pageController, controller: controller),
        const SizedBox(height: 61.43,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              CustomButton1(
                  backgroundColor: kPrimaryColor,
                  buttonWidth: 136.01,
                  buttonHeight: 47.67,
                  text: S.of(context).nextInBoarding,
                  onPressed: () async {
                    pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeIn,
                    );
                    if ((pageController.page ?? 0).round() == controller.length - 1) {
                                          await CacheHelper.putBoolean(key: CacheHelper.isOnBoard, value: false);

                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const SignUpView()));
                    }
                  }),
              const Spacer(),

              CustomButton1(
                  backgroundColor: const Color(0xFF171717),
                  text: S.of(context).skipInBoarding,
                  textColor: Colors.white,
                  buttonWidth: 136.01,
                  buttonHeight: 47.67,

                  onPressed: () async {
                    await CacheHelper.putBoolean(key: CacheHelper.isOnBoard, value: false);
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const SignUpView()));
                  }),

            ],
          ),
        )
      ],
    );

  }
  // Widget _buildLanguageButton(BuildContext context, String language,
  //     Locale locale, Locale currentLocale) {
  //   bool isSelected = locale == currentLocale;
  //   return OutlinedButton(

  //     onPressed: () {
  //       context.read<SettingsCubit>().changeLocale(locale);
  //       // _restartApp(context); // Use SettingsCubit to change locale
  //     },
  //     style: OutlinedButton.styleFrom(
  //       fixedSize: const Size(150,50),
  //       side: BorderSide(
  //           color: isSelected ? kPrimaryColor : const Color(0xFFD8D8D8)),
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.circular(11),
  //       ),
  //       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
  //     ),
  //     child: Text(
  //       language,
  //       style: TextStyle(
  //         fontSize: 18,
  //         fontWeight: FontWeight.w500,
  //         fontFamily: 'Lato',
  //         color: isSelected ? kPrimaryColor : const Color(0xFFD8D8D8),
  //       ),
  //     ),
  //   );
  // }
}
