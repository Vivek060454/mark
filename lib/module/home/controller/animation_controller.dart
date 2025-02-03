import 'dart:async';
import 'package:get/get.dart';

class ScrollingAnimationController extends GetxController {
  var verticalPosition = 0.0.obs;
  var horizontalPosition = 0.0.obs;
  var currentIndex = 0.obs;
  var showItem4 = false.obs;
  var moveItem3Left = false.obs;
  var hideItem3 = false.obs;
  Timer? timer;



  void startAnimation() {
    timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (currentIndex.value < 2) {
        verticalPosition.value -= 100;
      } else if (currentIndex.value == 2) {
        moveItem3Left.value = true;
        Future.delayed(const Duration(milliseconds: 600), () {
          showItem4.value = true;
        });
      }

      if (currentIndex.value == 3) {
        Future.delayed(const Duration(milliseconds: 800), () {
          hideItem3.value = true;
          verticalPosition.value = 0;
          horizontalPosition.value = 0;
          currentIndex.value = 0;
          showItem4.value = false;
          moveItem3Left.value = false;
        });
      } else {
        currentIndex.value++;
      }
    });
  }

  void resetAnimation() {
    verticalPosition.value = 0;
    horizontalPosition.value = 0;
    currentIndex.value = 0;
    showItem4.value = false;
    moveItem3Left.value = false;
    hideItem3.value = false;
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }
}


