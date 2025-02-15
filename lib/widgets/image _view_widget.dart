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
    this.canPlayVideo = true, // External flag for controlling play state
  });

  final Size size;
  final String image;
  final double? height;
  final double? borderRadius;
  final bool canPlayVideo;

  @override
  State<ImageView> createState() => _ImageViewState();
}

class _ImageViewState extends State<ImageView> {
  VideoPlayerController? _videoController;
  bool isVideoInitialized = false;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();

    final trimmedUrl = widget.image.trim();
    final isVideo = trimmedUrl.toLowerCase().endsWith('.mp4') ||
        trimmedUrl.toLowerCase().endsWith('.mkv') ||
        trimmedUrl.toLowerCase().endsWith('.webm');

    if (isVideo) {
      _initializeVideo(trimmedUrl);
    }
  }

  Future<void> _initializeVideo(String url) async {
    final directory = await getApplicationDocumentsDirectory();
    final filePath = '${directory.path}/${url.split('/').last}';

    final file = File(filePath);
    if (await file.exists()) {
      _setupVideoPlayer(filePath, url);
    } else {
      final storageHelper = FileStorageHelper();
      final localPath = await storageHelper.downloadFile(url, url.split('/').last);
      _setupVideoPlayer(localPath, url);
    }
  }

  void _setupVideoPlayer(String filePath, String url) {
    if (VideoControllerManager.hasController(url)) {
      _videoController = VideoControllerManager.getController(url);
      setState(() => isVideoInitialized = true);
    } else {
      _videoController = VideoPlayerController.file(File(filePath))
        ..initialize().then((_) {
          if (!mounted) return;
          setState(() {
            isVideoInitialized = true;
            _videoController!.pause(); // Start paused
          });
          VideoControllerManager.addController(url, _videoController!);
        }).catchError((error) {
          print('Error during video initialization: $error');
        });
    }
  }

  void _togglePlayPause() {
    if (!widget.canPlayVideo || _videoController == null) return;

    setState(() {
      _isPlaying = !_isPlaying;
      if (_isPlaying) {
        VideoControllerManager.pauseAllExcept(widget.image);
        _videoController!.play();
      } else {
        _videoController!.pause();
      }
    });
  }

  @override
  void dispose() {
    VideoControllerManager.disposeController(widget.image);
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
                                  _togglePlayPause();
                                  // _videoController!.value.isPlaying
                                  //     ? _videoController!.pause()
                                  //     : _videoController!.play();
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
                              "",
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




class ImageViewV2 extends StatefulWidget {
  const ImageViewV2({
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
  State<ImageViewV2> createState() => _ImageViewV2State();
}

class _ImageViewV2State extends State<ImageViewV2> {
  VideoPlayerController? _videoController;
  bool isVideoInitialized = false;

  @override
  void initState() {
    super.initState();
    final trimmedUrl = widget.image.trim();
    final isVideo = _isVideoFormat(trimmedUrl);

    if (isVideo) {
      _initializeVideo(trimmedUrl);
    }
  }

  bool _isVideoFormat(String url) {
    return url.toLowerCase().endsWith('.mp4') ||
        url.toLowerCase().endsWith('.mkv') ||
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
      // Assuming `FileStorageHelper` is implemented correctly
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
    final bool isImage = _isImageFormat(widget.image);
    final bool isVideo = _isVideoFormat(widget.image);

    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.borderRadius ?? 16),
      child: Container(
        height: widget.height ?? 320,
        width: widget.size.width,
        color: Colors.grey[200],
        child: isImage
            ? Image.network(
          widget.image,
          fit: BoxFit.contain, // Ensures the image fills the space without distortion
          width: widget.size.width,
          height: widget.height ?? 320,
        )
            : isVideo && isVideoInitialized && _videoController != null
            ? Stack(
          children: [
            AspectRatio(
              aspectRatio: _videoController!.value.aspectRatio,
              child: VideoPlayer(_videoController!),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: VideoProgressIndicator(
                _videoController!,
                allowScrubbing: true,
                colors: VideoProgressColors(
                  playedColor: Colors.red,
                  bufferedColor: Colors.white,
                ),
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
          child: Text(
            "Invalid or unsupported format",
            style: TextStyle(fontSize: 14, color: Colors.black),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

class VideoControllerManager {
  static final Map<String, VideoPlayerController> _controllers = {};

  static bool hasController(String url) {
    return _controllers.containsKey(url);
  }

  static VideoPlayerController? getController(String url) {
    return _controllers[url];
  }

  static void addController(String url, VideoPlayerController controller) {
    _controllers[url]?.dispose(); // Dispose existing controller if present
    _controllers[url] = controller;
  }

  static void pauseAllExcept(String url) {
    for (var entry in _controllers.entries) {
      if (entry.key != url) {
        entry.value.pause();
      }
    }
  }

  static void disposeAll() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    _controllers.clear();
  }

  static void disposeController(String url) {
    _controllers[url]?.dispose();
    _controllers.remove(url);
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
