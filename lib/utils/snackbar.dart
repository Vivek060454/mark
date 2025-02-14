import 'package:flutter/material.dart';
import 'package:mark_app/utils/app_colors.dart';

class CustomToast {
  static void showToast(
    BuildContext context, {
    required String title,
    // String? subtitle,
    required bool status,
    Duration duration = const Duration(seconds: 2),
  }) {
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => ToastWidget(
        title: title,
        // subtitle: subtitle ?? '',
        duration: duration,
        onClose: () => overlayEntry.remove(),
        status: status,
      ),
    );

    Overlay.of(context).insert(overlayEntry);
  }
}

class ToastWidget extends StatefulWidget {
  final String title;
  final Duration duration;
  final VoidCallback onClose;
  final bool status;

  const ToastWidget({
    required this.title,
    required this.duration,
    required this.onClose,
    required this.status,
    super.key,
  });

  @override
  ToastWidgetState createState() => ToastWidgetState();
}

class ToastWidgetState extends State<ToastWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _animationController.forward();

    Future.delayed(widget.duration, () {
      if (mounted) {
        widget.onClose();
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).size.height * 0.1,
      left: MediaQuery.of(context).size.width * 0.05,
      right: MediaQuery.of(context).size.width * 0.05,
      child: _buildToastContent(),
    );
  }

  Widget _buildToastContent() {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white, // Background color set to white
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                // Slight shadow for visibility
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  widget.status
                      ? const Icon(
                          Icons.celebration,
                          size: 24,
                          color: AppColors.redColor,
                        )
                      : const SizedBox(),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.title,
                      style: const TextStyle(
                        color: Colors.red, // Text color set to red
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return SizedBox(
                    height: 4,
                    width: double.infinity,
                    child: Align(
                      alignment: Alignment.centerLeft, // Starts from left
                      child: FractionallySizedBox(
                        widthFactor: _animationController.value,
                        // Expands from left to right
                        child: Container(
                          height: 4,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: AppColors.borderGradient,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
