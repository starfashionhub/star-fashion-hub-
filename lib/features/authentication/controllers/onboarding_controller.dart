import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController{
  static OnboardingController get instance => Get.find();

  //variables
final pageController =  PageController();
Rx<int> currentPageIndex = 0.obs;

void UpdatePageIndicator(index) => currentPageIndex.value =index;

void dotNavigationClick(index){
currentPageIndex.value =index;
pageController.jumpTo(index);
}
void nextPage(){
  if(currentPageIndex.value == 2){
   // Get.offAll(const Login());
  }else {
    int page = currentPageIndex.value + 1;
    pageController.jumpToPage(page);
  }

}
void skipPage(){

}


}