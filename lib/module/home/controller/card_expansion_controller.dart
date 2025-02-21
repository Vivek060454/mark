import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:collection';

class CardExpansionController extends GetxController {
  RxInt currentIndex = (-1).obs;
  RxBool isExpanded = false.obs;
  RxBool shouldHideOthers = false.obs;
  Timer? timer;

  bool hasExpandedOnce = false;
  bool isUpdating = false;
  Queue<int> expansionQueue = Queue<int>();
  bool isProcessingQueue = false;

  int prevExecutions = 0;
  int prevTotalUsers = 0;
  int prevNoOfTeams = 0;

  void startAutoUpdate(Future<Map<String, int>> Function() fetchData) {
    stopAutoUpdate();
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

    // Start expansion queue if not running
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
      await Future.delayed(const Duration(seconds: 2));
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

  void expandAllSequentiallyOnce() async {
    if (hasExpandedOnce) return;

    hasExpandedOnce = true;

    await Future.delayed(const Duration(seconds: 3));

    List<int> indices = [1,0, 2];

    for (int index in indices) {
      _expandContainer(index);
      await Future.delayed(const Duration(seconds: 2));
    }
  }

  @override
  void onInit() {
    super.onInit();
    expandAllSequentiallyOnce(); 
  }

  @override
  void onClose() {
    stopAutoUpdate();
    super.onClose();
  }
}
