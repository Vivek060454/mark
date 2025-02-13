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
    timer = Timer.periodic(Duration(seconds: 2), (t) async {
      var newData = await fetchData(); // Fetch API data

      if (newData == null) return;

      // Check if any value increased
      if (newData['noOfExecution'] > prevExecutions) {
        _expandContainer(0);
        prevExecutions = newData['noOfExecution'];
      } else if (newData['totalUsers'] > prevTotalUsers) {
        _expandContainer(1);
        prevTotalUsers = newData['totalUsers'];
      } else if (newData['noOfTeams'] > prevNoOfTeams) {
        _expandContainer(2);
        prevNoOfTeams = newData['noOfTeams'];
      }
    });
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
}
