import 'package:get/get.dart';
import 'dart:async';

import '../../../utils/strings_utils.dart';

class TypingController extends GetxController {
  final List<String> hintTexts = ["${AppString().whatOnYourMind}...", '${AppString().shareItWithEveryone}...'];
  var displayedText = "".obs;
  int currentHintIndex = 0;
  int charIndex = 0;

  @override
  void onInit() {
    super.onInit();
    startTypingEffect();
  }

  void startTypingEffect() async {
    while (true) {
      for (currentHintIndex = 0; currentHintIndex < hintTexts.length; currentHintIndex++) {
        // Typing animation
        for (charIndex = 0; charIndex <= hintTexts[currentHintIndex].length; charIndex++) {
          displayedText.value = hintTexts[currentHintIndex].substring(0, charIndex);
          await Future.delayed(Duration(milliseconds: 100)); // Typing speed
        }

        // Wait before erasing
        await Future.delayed(Duration(seconds: 1));

        // **Fast Erasing (almost instant)**
        displayedText.value = "";
        await Future.delayed(Duration(milliseconds: 50)); // Fast clear

        // Wait before starting next text
        await Future.delayed(Duration(milliseconds: 500));
      }
    }
  }
}
