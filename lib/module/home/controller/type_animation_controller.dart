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
    displayedText.value = "";
    while (true) {
      for (currentHintIndex = 0; currentHintIndex < hintTexts.length; currentHintIndex++) {
        for (charIndex = 0; charIndex <= hintTexts[currentHintIndex].length; charIndex++) {
          displayedText.value = hintTexts[currentHintIndex].substring(0, charIndex);
          await Future.delayed(const Duration(milliseconds: 100));
        }

        await Future.delayed(const Duration(seconds: 1));

        displayedText.value = "";
        await Future.delayed(const Duration(milliseconds: 50));

        await Future.delayed(const Duration(milliseconds: 500));
      }
    }
  }
}
