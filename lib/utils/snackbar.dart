import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/app_text.dart';

//
// class CustomToast {
//   static void showToast({
//     required String title,
//     required bool status,
//     Duration duration = const Duration(seconds: 2),
//   }) {
//     //  Ensure we get the correct overlay context
//     final context = Get.overlayContext;
//     if (context == null) {
//       debugPrint("Overlay context not found! Cannot show toast.");
//       return;
//     }
//
//     //  Create Overlay Entry
//     late OverlayEntry overlayEntry;
//
//     overlayEntry = OverlayEntry(
//       builder: (context) => ToastWidget(
//         title: title,
//         duration: duration,
//         onClose: () {
//           overlayEntry.remove();
//         },
//         status: status,
//       ),
//     );
//
//     //  Insert Overlay Entry
//     Future.delayed(Duration.zero, () {
//       Overlay.of(context)?.insert(overlayEntry);
//     });
//   }
// }
//
// class ToastWidget extends StatefulWidget {
//   final String title;
//   final Duration duration;
//   final VoidCallback onClose;
//   final bool status;
//
//   const ToastWidget({
//     required this.title,
//     required this.duration,
//     required this.onClose,
//     required this.status,
//     super.key,
//   });
//
//   @override
//   ToastWidgetState createState() => ToastWidgetState();
// }
//
// class ToastWidgetState extends State<ToastWidget>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _animationController;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _animationController = AnimationController(
//       vsync: this,
//       duration: widget.duration,
//     );
//
//     _animationController.forward();
//
//     Future.delayed(widget.duration, () {
//       if (mounted) {
//         widget.onClose();
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Positioned(
//       top: MediaQuery.of(context).size.height * 0.05,
//       left: MediaQuery.of(context).size.width * 0.05,
//       right: MediaQuery.of(context).size.width * 0.05,
//       child: _buildToastContent(),
//     );
//   }
//
//   Widget _buildToastContent() {
//     return Material(
//       child: Stack(
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//             decoration: BoxDecoration(
//               color: Colors.white, // Background color set to white
//               borderRadius: BorderRadius.circular(12),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.1),
//                   // Slight shadow for visibility
//                   blurRadius: 6,
//                   offset: const Offset(0, 3),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Row(
//                   children: [
//                     widget.status
//                         ? const Icon(
//                             Icons.celebration,
//                             size: 24,
//                             color: AppColors.redColor,
//                           )
//                         : const SizedBox(),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Text(
//                         widget.title,
//                         style: const TextStyle(
//                           color: Colors.red, // Text color set to red
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 8),
//                 AnimatedBuilder(
//                   animation: _animationController,
//                   builder: (context, child) {
//                     return SizedBox(
//                       height: 4,
//                       width: double.infinity,
//                       child: Align(
//                         alignment: Alignment.centerLeft, // Starts from left
//                         child: FractionallySizedBox(
//                           widthFactor: _animationController.value,
//                           // Expands from left to right
//                           child: Container(
//                             height: 4,
//                             decoration: BoxDecoration(
//                               gradient: LinearGradient(
//                                 colors: AppColors.borderGradient,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class CustomFlushBar {
  static void show({
    required BuildContext context,
    required String message,
    required bool status,
    Duration duration = const Duration(seconds: 2),
  }) {
    Flushbar(
      borderRadius: BorderRadius.circular(8),
      padding: EdgeInsets.all(10),
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      flushbarPosition: FlushbarPosition.TOP,
      backgroundColor: Colors.white,
      // Background same as Toast
      messageText: _buildToastContent(message, status, duration),
      duration: duration,
      boxShadows: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1), // Same as Toast
          blurRadius: 6,
          offset: const Offset(0, 3),
        ),
      ],
    ).show(context);
  }

  static Widget _buildToastContent(
      String title, bool status, Duration duration) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            status
                ? const Icon(
                    Icons.celebration,
                    size: 24,
                    color: Colors.red, // Same as Toast Icon
                  )
                : const SizedBox(),
            const SizedBox(width: 12),
            Expanded(
              child: AppText(
                text: title,
                maxLines: 2,
                color: Colors.red,
                // Text color same as Toast
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        _GradientProgressBar(duration: duration),
        // 👈 Gradient Progress Bar Added
      ],
    );
  }
}

class _GradientProgressBar extends StatefulWidget {
  final Duration duration;

  const _GradientProgressBar({required this.duration});

  @override
  _GradientProgressBarState createState() => _GradientProgressBarState();
}

class _GradientProgressBarState extends State<_GradientProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: SizedBox(
            height: 4,
            width: double.infinity,
            child: Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: _animationController.value,
                child: Container(
                  height: 4,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: AppColors
                          .borderGradient, // 👈 Replace with AppColors.borderGradient if needed
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
