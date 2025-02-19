import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:collection';

class CardExpansionController extends GetxController {
  RxInt currentIndex = (-1).obs;
  RxBool isExpanded = false.obs;
  RxBool shouldHideOthers = false.obs;
  Timer? timer;

  bool isFirstLaunch = true; // Track first app launch

  // Store previous values
  int prevExecutions = 0;
  int prevTotalUsers = 0;
  int prevNoOfTeams = 0;

  bool isUpdating = false;
  Queue<int> expansionQueue = Queue<int>(); // Queue to handle sequential expansion
  bool isProcessingQueue = false;

  void startAutoUpdate(Future<Map<String, int>> Function() fetchData) {
    stopAutoUpdate(); // Ensure no duplicate timers
    timer = Timer.periodic(const Duration(minutes: 300), (t) async {
      if (isUpdating) return;

      isUpdating = true;
      try {
        var newData = await fetchData();
        if (newData.isNotEmpty) {
          _handleDataUpdate(newData);
        }
      } catch (e) {
        debugPrint("API Fetch Error: $e");
      }
      isUpdating = false;
    });
  }

  void stopAutoUpdate() {
    timer?.cancel();
    timer = null;
  }

  void _handleDataUpdate(Map<String, int> newData) {
    if (isFirstLaunch) {
      isFirstLaunch = false;
      _expandContainer(1); // Expand index 0 only on first launch
      return;
    }

    // Check and queue expansions based on API updates
    if (newData['noOfExecution']! > prevExecutions) {
      expansionQueue.add(1);
      prevExecutions = newData['noOfExecution']!;
    }
    if (newData['totalUsers']! > prevTotalUsers) {
      expansionQueue.add(0);
      prevTotalUsers = newData['totalUsers']!;
    }
    if (newData['noOfTeams']! > prevNoOfTeams) {
      expansionQueue.add(2);
      prevNoOfTeams = newData['noOfTeams']!;
    }

    // Start processing the queue if not already running
    if (!isProcessingQueue) {
      _processExpansionQueue();
    }
  }

  void _processExpansionQueue() async {
    if (expansionQueue.isEmpty) {
      isProcessingQueue = false;
      return;
    }

    isProcessingQueue = true;
    while (expansionQueue.isNotEmpty) {
      int index = expansionQueue.removeFirst();
      _expandContainer(index);
      await Future.delayed(const Duration(seconds: 2)); // Delay before next expansion
    }
    isProcessingQueue = false;
  }

  void _expandContainer(int index) {
    shouldHideOthers.value = true;
    currentIndex.value = index;
    isExpanded.value = true;

    Future.delayed(const Duration(seconds: 1), () {
      isExpanded.value = false;
      shouldHideOthers.value = false;
    });
  }

  @override
  void onInit() {
    super.onInit();
    _expandContainer(0); // Expand 0 index on first launch
  }

  @override
  void onClose() {
    stopAutoUpdate(); // Stop the timer when the controller is disposed
    super.onClose();
  }
}
