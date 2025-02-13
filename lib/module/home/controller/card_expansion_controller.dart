import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardExpansionController extends GetxController {
  RxInt currentIndex = (-1).obs;
  RxBool isExpanded = false.obs;
  RxBool shouldHideOthers = false.obs;
  Timer? timer;
  final List<Color> _colors = [Colors.red, Colors.blue, Colors.green];

  // void expandAndCollapseContainers() {
  //
  //   timer = Timer.periodic(Duration(seconds: 4), (t) {
  //     // print("hello ${t.tick}");
  //     timer =t;
  //     if (currentIndex.value < _colors.length - 1) {
  //       shouldHideOthers.value = true; // Hide other children during expansion
  //       currentIndex.value++; // Move to the next container
  //       isExpanded.value = true; // Expand the current container
  //
  //       Future.delayed(Duration(seconds: 1), () {
  //         // print("expand 999");
  //         isExpanded.value = false; // Collapse the current container
  //         shouldHideOthers.value = false; // Show all children again
  //       });
  //     } else {
  //       currentIndex.value = -1;
  //       // Reset to the first container
  //     }
  //   });
  // }
  void expandAndCollapseContainers() {
    List<int> sequence = [1, 0, 2]; // Define the order of indices
    int seqIndex = 0; // Track the current index in sequence

    timer = Timer.periodic(Duration(seconds: 4), (t) {
      timer = t;

      if (seqIndex < sequence.length) {
        shouldHideOthers.value = true; // Hide other children during expansion
        currentIndex.value = sequence[seqIndex]; // Set index based on sequence
        isExpanded.value = true; // Expand the current container

        Future.delayed(Duration(seconds: 1), () {
          isExpanded.value = false; // Collapse the current container
          shouldHideOthers.value = false; // Show all children again
        });

        seqIndex = (seqIndex + 1) % sequence.length; // Cycle through sequence
      }
    });
  }



}
