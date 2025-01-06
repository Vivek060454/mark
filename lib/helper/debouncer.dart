import 'dart:async';
import 'dart:ui';

import 'package:flutter/rendering.dart';

class Debouncer {
  // The time in milliseconds to wait before executing the action.
  final int milliseconds;

  // The action (function) to be executed after the debounce period.
  late VoidCallback action;

  // Timer to control the debounce delay.
  Timer? _timer;

  // Constructor to initialize the debounce duration.
  Debouncer({required this.milliseconds});

  // This method is called to initiate the debounce logic.
  // It takes an 'action' (a function) as a parameter, which will be executed after the debounce period.
  run(VoidCallback action) {
    // Store the provided action to be executed later.
    this.action = action;

    // If there's an existing timer, cancel it to reset the debounce.
    if (_timer != null) {
      _timer!.cancel();
    }

    // Create a new timer with the specified duration.
    _timer = Timer(Duration(milliseconds: milliseconds), _onTimeout);
  }

  // This private method is called when the timer expires.
  _onTimeout() {
    // Execute the stored action, which is the function provided when calling 'run'.
    action();
  }
}
