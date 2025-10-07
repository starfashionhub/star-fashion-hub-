import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:try001/features/authentication/controllers/onboarding_controller.dart';
import 'package:try001/features/authentication/screen/Login.dart';
import 'package:try001/utils/constants/colors.dart';
import 'package:try001/utils/constants/image_strings.dart';
import 'package:try001/utils/constants/sizes.dart';
import 'package:try001/utils/constants/texts.dart';

class Onboardingscreen extends StatelessWidget {
  const Onboardingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());

    return Scaffold(
      body: Stack(
        children: [
          // horizontal scroller page
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.UpdatePageIndicator,
            children: const [
              OnboardingPage(
                image: TImages.onBoardingImage1,
                title: TTexts.onBoardingTitle1,
                subTitle: TTexts.onBoardingSubTitle1,
              ),
              OnboardingPage(
                image: TImages.onBoardingImage2,
                title: TTexts.onBoardingTitle2,
                subTitle: TTexts.onBoardingSubTitle2,
              ),
              OnboardingPage(
                image: TImages.onBoardingImage3,
                title: TTexts.onBoardingTitle3,
                subTitle: TTexts.onBoardingSubTitle3,
              ),
            ],
          ),

          // skip button
          Positioned(
            top: 10.0,
            right: Tsize.defaultSpace,
            child: TextButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => Login()));
              },
              child: const Text("Skip"),
            ),
          ),

          //Smooth page indicator
          Positioned(
            bottom: 10,
            left: Tsize.defaultSpace,
            child: SmoothPageIndicator(
              controller: controller.pageController,
              onDotClicked: controller.dotNavigationClick,
              count: 3,

              effect: ExpandingDotsEffect(
                activeDotColor:
                    Theme.of(context).brightness == Brightness.dark
                        ? Tcolors.light
                        : Tcolors.dark,
                dotHeight: 6,
              ),
            ),
          ),

          //next button
          Positioned(
            bottom: 10.0,
            right: Tsize.defaultSpace,
            child: ElevatedButton(
              onPressed: () => OnboardingController.instance.nextPage(),
              style: ElevatedButton.styleFrom(
                shape: const CircleBorder(),
                backgroundColor:
                    Theme.of(context).brightness == Brightness.dark
                        ? Tcolors.primarycolor
                        : Tcolors.black,
              ),
              child: const Icon(Icons.arrow_right),
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
  });

  final String image, title, subTitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Tsize.defaultSpace),
      child: Column(
        children: [
          Image(width: 100.0, height: 400.0, image: AssetImage(image)),
          Text(
            title,
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: Tsize.spaceBtwItems),
          Text(
            subTitle,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
