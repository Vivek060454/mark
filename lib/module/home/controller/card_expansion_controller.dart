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

  bool isUpdating = false; // Prevents duplicate API calls

  void startAutoUpdate(Function fetchData) {
    stopAutoUpdate(); // Ensure no duplicate timers
    timer = Timer.periodic(Duration(seconds: 5), (t) async {
      if (isUpdating) return;

      isUpdating = true;
      var newData = await fetchData();
      isUpdating = false;

      if (newData == null || newData.isEmpty) return;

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

  void stopAutoUpdate() {
    timer?.cancel();
    timer = null;
  }

  void _expandContainer(int index) {
    shouldHideOthers.value = true;
    currentIndex.value = index;
    isExpanded.value = true;

    Future.delayed(Duration(seconds: 1), () {
      isExpanded.value = false;
      shouldHideOthers.value = false;
    });
  }

  @override
  void onClose() {
    stopAutoUpdate(); // Cancel the timer when the controller is disposed
    super.onClose();
  }
}
