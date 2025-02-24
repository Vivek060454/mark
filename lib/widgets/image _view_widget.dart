import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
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
    this.play = false, // Default false, meaning video won't play unless enabled
  });

  final Size size;
  final String image;
  final double? height;
  final double? borderRadius;
  final bool play;

  @override
  State<ImageView> createState() => _ImageViewState();
}

class _ImageViewState extends State<ImageView> {
  VideoPlayerController? _videoController;
  bool isVideoInitialized = false;
  bool isPlaying = false; // Track play state

  static VideoPlayerController? _currentVideoController; // Tracks currently playing video

  @override
  void initState() {
    super.initState();
    _initializeMedia();
  }

  void _initializeMedia() {
    final trimmedUrl = widget.image.trim();
    final isVideo = _isVideoFormat(trimmedUrl);
    if (isVideo) {
      _initializeVideo(trimmedUrl);
    }
  }

  bool _isVideoFormat(String url) {
    return url.toLowerCase().endsWith('.mp4') ||
        url.toLowerCase().endsWith('.mkv') ||
        url.toLowerCase().endsWith('.mov') ||
        url.toLowerCase().endsWith('.webm');
  }

  bool _isImageFormat(String url) {
    return url.toLowerCase().endsWith('.png') ||
        url.toLowerCase().endsWith('.jpg') ||
        url.toLowerCase().endsWith('.jpeg') ||
        url.toLowerCase().endsWith('.svg') ||
        url.toLowerCase().endsWith('.jfif');
  }

  Future<void> _initializeVideo(String url) async {
    final directory = await getApplicationDocumentsDirectory();
    final filePath = '${directory.path}/${url.split('/').last}';
    final file = File(filePath);

    if (await file.exists()) {
      _setupVideoPlayer(filePath);
    } else {
      // Simulate file download (replace with actual file downloading logic)
      _setupVideoPlayer(url); // Assuming the URL is valid for direct use
    }
  }

  void _setupVideoPlayer(String filePath) {
    // _videoController = VideoPlayerController.networkUrl(File(filePath))
    _videoController = VideoPlayerController.networkUrl(Uri.parse(filePath))
      ..initialize().then((_) {
        setState(() {
          isVideoInitialized = true;
          _videoController!.pause(); // Ensure the video starts paused
          isPlaying = false;
        });
      }).catchError((error) {
        print('Error initializing video: $error');
      });

    // Listen for video completion
    _videoController!.addListener(() {
      if (_videoController!.value.position >= _videoController!.value.duration) {
        setState(() {
          isPlaying = false; // Ensure UI updates when video ends
        });
      }
    });
  }

  void _togglePlayPause() {
    if (_videoController == null || !widget.play) return;

    setState(() {
      if (_videoController!.value.position >= _videoController!.value.duration) {
        _videoController!.seekTo(Duration.zero);
        _videoController!.play();
        isPlaying = true;
      } else {
        if (isPlaying) {
          _videoController!.pause();
          isPlaying = false;
        } else {
          _currentVideoController?.pause();
          _currentVideoController = _videoController;
          _videoController!.play();
          isPlaying = true;
        }
      }
    });
  }

  @override
  void dispose() {
    if (_currentVideoController == _videoController) {
      _currentVideoController = null;
    }
    _videoController?.pause();
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isImage = _isImageFormat(widget.image);
    final bool isVideo = _isVideoFormat(widget.image);
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.borderRadius ?? 16),
      child: Container(
        height: widget.height ?? 320,
        width: widget.size.width,
        color: Colors.grey[200],
        child: isImage
            ? squareNetworkCacheImgWidget(
                radius: widget.borderRadius,
                imageUrl: widget.image,
                height: widget.height ?? 290.dp,
                width: MediaQuery.of(context).size.width,
                fit: BoxFit.cover,
              )
            : isVideo && isVideoInitialized && _videoController != null
                ? MyRippleEffectWidget(
          onTap: widget.play ? _togglePlayPause : null,
                  child: Stack(
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: AspectRatio(
                            aspectRatio: _videoController!.value.aspectRatio,
                            child: VideoPlayer(_videoController!),
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: VideoProgressIndicator(
                            _videoController!,
                            allowScrubbing: true,
                            colors: const VideoProgressColors(
                              playedColor: Colors.red,
                              bufferedColor: Colors.white,
                            ),
                          ),
                        ),
                        isPlaying?SizedBox():     Align(
                          alignment: Alignment.center,
                          child: IconButton(
                            iconSize: 64,
                            icon: Icon(
                             Icons.play_circle_filled,
                              color: Colors.white,
                            ),
                            onPressed: widget.play ? _togglePlayPause : null,
                          ),
                        ),
                      ],
                    ),
                )
                : const Center(
                    child: Text(
                      "",
                      style: TextStyle(fontSize: 14, color: Colors.black),
                      textAlign: TextAlign.center,
                    ),
                  ),
      ),
    );
  }
}

class FileStorageHelper {
  Future<String> downloadFile(String url, String fileName) async {
    final directory = await getApplicationDocumentsDirectory();
    final filePath = '${directory.path}/$fileName';

    final response = await http.get(Uri.parse(url));
    final file = File(filePath);

    await file.writeAsBytes(response.bodyBytes);
    return filePath;
  }
}
