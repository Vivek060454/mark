import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_player/video_player.dart';
import 'package:http/http.dart' as http;

import 'network_cache_image_widget.dart';

class ImageView extends StatefulWidget {
  const ImageView({
    super.key,
    required this.size,
    required this.image,
    this.height,
    this.borderRadius,
  });

  final Size size;
  final String image;
  final double? height;
  final double? borderRadius;

  @override
  State<ImageView> createState() => _ImageViewState();
}

class _ImageViewState extends State<ImageView> {
  VideoPlayerController? _videoController;
  bool isVideoInitialized = false;

  @override
  void initState() {
    super.initState();

    final trimmedUrl = widget.image.trim();
    final isVideo = trimmedUrl.toLowerCase().endsWith('.mp4') ||
        trimmedUrl.toLowerCase().endsWith('.mkv') ||
        trimmedUrl.toLowerCase().endsWith('.webm');

    if (isVideo) {
      // Check if the video is already downloaded
      _initializeVideo(trimmedUrl);
      print('URL is a recognized video format: $trimmedUrl');
    } else {
      print('URL is not a recognized video format: $trimmedUrl');
    }
  }

  Future<void> _initializeVideo(String url) async {
    final directory = await getApplicationDocumentsDirectory();
    final filePath = '${directory.path}/${url.split('/').last}';

    final file = File(filePath);
    if (await file.exists()) {
      _setupVideoPlayer(filePath);
    } else {
      final storageHelper = FileStorageHelper();
      final localPath = await storageHelper.downloadFile(url, url.split('/').last);
      _setupVideoPlayer(localPath);
    }
  }

  void _setupVideoPlayer(String filePath) {
    _videoController = VideoPlayerController.file(File(filePath))
      ..initialize().then((_) {
        setState(() {
          isVideoInitialized = true;
          _videoController!.pause();
        });
      }).catchError((error) {
        print('Error during video initialization: $error');
      });
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isImage = widget.image.trim().toLowerCase().endsWith('.png') ||
        widget.image.trim().toLowerCase().endsWith('.jpg') ||
        widget.image.trim().toLowerCase().endsWith('.jpeg') ||
        widget.image.trim().toLowerCase().endsWith('.svg')||
        widget.image.trim().toLowerCase().endsWith('.jfif');

    return SizedBox(
      height: widget.height ?? 320.dp,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              // color: Theme.of(context).colorScheme.onInverseSurface,
              borderRadius: BorderRadius.circular(16),
              // border: Border.all(color: Theme.of(context).colorScheme.outline),
            ),
            height: size.height,
            width: size.width,
            child: isImage
                ? squareNetworkCacheImgWidget(
                    radius: widget.borderRadius,
                    imageUrl: widget.image,
                    height: widget.height ?? 290.dp,
                    width: MediaQuery.of(context).size.width,
                    fit: BoxFit.cover,
                  )
                : (isVideoInitialized && _videoController != null
                    ? Stack(
                        children: [
                          SizedBox(
                            width: MediaQuery.of(context).size.width,
                            child: AspectRatio(
                              aspectRatio: _videoController!.value.aspectRatio,
                              child: Align(
                                alignment: Alignment.center,
                                child: VideoPlayer(_videoController!),
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: VideoProgressIndicator(
                              _videoController!,
                              allowScrubbing: true,
                            ),
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: IconButton(
                              iconSize: 64,
                              icon: Icon(
                                _videoController!.value.isPlaying
                                    ? Icons.pause_circle_filled
                                    : Icons.play_circle_filled,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                setState(() {
                                  _videoController!.value.isPlaying
                                      ? _videoController!.pause()
                                      : _videoController!.play();
                                });
                              },
                            ),
                          ),
                        ],
                      )
                    : Center(
                        child: Container(
                          height: widget.height ?? 290.dp,
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                              color: Colors.grey[200], borderRadius: BorderRadius.circular(widget.borderRadius ?? 0)),
                          child: Center(
                            child: Text(
                              "Invalid or unsupported format",
                              style: TextStyle(
                                fontSize: 14.dp,
                                color: Colors.black,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      )),
          ),
        ],
      ),
    );
  }
}

class FileStorageHelper {
  // Method to save image or video locally
  Future<String> downloadFile(String url, String fileName) async {
    // Get the directory to store the file
    final directory = await getApplicationDocumentsDirectory();
    final filePath = '${directory.path}/$fileName';

    // Download the file from URL
    final response = await http.get(Uri.parse(url));
    final file = File(filePath);

    // Save the file locally
    await file.writeAsBytes(response.bodyBytes);
    return filePath;
  }
}
