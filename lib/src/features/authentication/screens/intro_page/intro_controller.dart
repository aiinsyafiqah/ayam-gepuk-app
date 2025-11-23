import 'package:get/get.dart';
import 'package:liquid_swipe/PageHelpers/LiquidController.dart';

class WelcomeScreenController extends GetxController{
    
    final controller = LiquidController();

    RxInt currentPage = 0.obs;

  //To update to current page index
  void changePage(int index){
    currentPage.value = index;
  }

  //Jump after enter skip
  void jumpToPage(int page){
    controller.jumpToPage(page: page);
  }

  //move to next page 
  void nextPage(){
    int nextPage = controller.currentPage + 1;
    if(nextPage > 3) return;
    controller.animateToPage(page: nextPage);
  }
}