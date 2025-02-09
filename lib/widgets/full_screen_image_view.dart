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
        body: Stack(
          children: [
            isReferenceImage ?? false
                ? Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: SizedBox(
                        height: MediaQuery.sizeOf(context).height / 2,
                        width: MediaQuery.sizeOf(context).width / 1.1,
                        child: squareNetworkCacheImgWidget(
                          imageUrl: imageUrl,
                          fit: BoxFit.contain,
                          errorWidget: (context, error, stackTrace) =>
                              const Icon(Icons.broken_image,
                                  color: Colors.white),
                        ),
                      ),
                    ),
                  )
                : Center(
                    child: InteractiveViewer(
                      maxScale: 5.0,
                      minScale: 1.0,
                      child: Image.file(
                        File(imageUrl),
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.broken_image, color: Colors.white),
                      ),
                    ),
                  ),
            // Close Button
            Positioned(
              top: 100,
              right: 20,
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
    );
  }
}
