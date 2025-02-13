import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardExpansionController extends GetxController {
  RxInt currentIndex = (-1).obs;
  RxBool isExpanded = false.obs;
  RxBool shouldHideOthers = false.obs;
  Timer? timer;

  // Store previous values
  int prevExecutions = 0;
  int prevTotalUsers = 0;
  int prevNoOfTeams = 0;

  void startAutoUpdate(Function fetchData) {
    timer?.cancel(); // Cancel any existing timer
    timer = Timer.periodic(Duration(seconds: 5), (t) async {
      if (isUpdating) return; // Prevent duplicate API calls if still processing

      isUpdating = true; // Set flag to prevent multiple API calls
      var newData = await fetchData(); // Fetch API data
      isUpdating = false; // Reset flag after fetching

      if (newData == null) return;

      bool shouldExpand = false;
      int? expandIndex;

      if (newData['noOfExecution'] > prevExecutions) {
        expandIndex = 0;
        prevExecutions = newData['noOfExecution'];
        shouldExpand = true;
      }
      if (newData['totalUsers'] > prevTotalUsers) {
        expandIndex = 1;
        prevTotalUsers = newData['totalUsers'];
        shouldExpand = true;
      }
      if (newData['noOfTeams'] > prevNoOfTeams) {
        expandIndex = 2;
        prevNoOfTeams = newData['noOfTeams'];
        shouldExpand = true;
      }

      if (shouldExpand && expandIndex != null) {
        _expandContainer(expandIndex);
      }
    });
  }

// Prevents UI from continuously triggering API calls
  bool isUpdating = false;

  void _expandContainer(int index) {
    shouldHideOthers.value = true;
    currentIndex.value = index;
    isExpanded.value = true;

    Future.delayed(Duration(seconds: 1), () {
      isExpanded.value = false;
      shouldHideOthers.value = false;
    });
  }

}
