import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/app_colors.dart';

import 'network_cache_image_widget.dart';

class FullScreenImageViewer extends StatelessWidget {
  final String imageUrl;
  final bool? isReferenceImage;

  const FullScreenImageViewer({
    super.key,
    required this.imageUrl,
    this.isReferenceImage = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.back();
      },
      child: Scaffold(
        backgroundColor: AppColors.black.withOpacity(0.9),
        body: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: SizedBox(
              height: 400,
              width: 400,
              child: Stack(
                children: [
                  // Image display
                  Positioned.fill(
                    child: isReferenceImage ?? false
                        ? squareNetworkCacheImgWidget(
                            imageUrl: imageUrl,
                            fit: BoxFit.contain,
                            height: 400,
                            width: 400,
                            errorWidget: (context, error, stackTrace) =>
                                const Icon(Icons.broken_image, color: Colors.white),
                          )
                        : InteractiveViewer(
                            maxScale: 5.0,
                            minScale: 1.0,
                            child: Image.file(
                              File(imageUrl),
                              height: 400,
                              width: 400,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(Icons.broken_image, color: Colors.white),
                            ),
                          ),
                  ),
                  // Close Button inside the image
                  Positioned(
                    top: 10,
                    right: 10,
                    child: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
