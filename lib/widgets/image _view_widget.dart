import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:video_player/video_player.dart';
import 'network_cache_image_widget.dart';

class ImageView extends StatefulWidget {
  const ImageView({
    super.key,
    required this.size,
    required this.image,
  });

  final Size size;
  final String image;

  @override
  State<ImageView> createState() => _ImageViewState();
}

class _ImageViewState extends State<ImageView> {
  late VideoPlayerController? _videoController;
  bool isVideoInitialized = false;

  @override
  void initState() {
    super.initState();

    final trimmedUrl = widget.image.trim(); // Ensure no leading/trailing spaces
    final isVideo = trimmedUrl.toLowerCase().endsWith('.mp4') ||
        trimmedUrl.toLowerCase().endsWith('.mkv') ||
        trimmedUrl.toLowerCase().endsWith('.webm');

    if (isVideo) {
      print('Initializing Video Player for URL: $trimmedUrl');
      try {
        _videoController = VideoPlayerController.network(
          trimmedUrl, // Ensure the URL is parsed correctly
        );

        _videoController!.initialize().then((_) {
          setState(() {
            isVideoInitialized = true;
            _videoController!.play(); // Auto-play video after initialization
          });
        }).catchError((error) {
          print('Error during video initialization: $error');
        });
      } catch (e) {
        print('Failed to parse or initialize VideoPlayerController: $e');
      }
    } else {
      _videoController = null;
      print('URL is not a recognized video format: $trimmedUrl');
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // Determine if the content URL is for an image
    final isImage = widget.image.trim().toLowerCase().endsWith('.png') ||
        widget.image.trim().toLowerCase().endsWith('.jpg') ||
        widget.image.trim().toLowerCase().endsWith('.jpeg') ||
        widget.image.trim().toLowerCase().endsWith('.svg');

    return SizedBox(
      height: 320.dp,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.onInverseSurface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Theme.of(context).colorScheme.outline),
            ),
            height: size.height,
            width: size.width,
            child: isImage
                ? squareNetworkCacheImgWidget(
              imageUrl: widget.image,
              height: 290.dp,
              width: MediaQuery.of(context).size.width,
            )
                : (isVideoInitialized && _videoController != null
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
                  ),
                ),
                Align(
                  alignment: Alignment.center,
                  child: IconButton(
                    iconSize: 64.dp,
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
                height: 290.dp,
                width: MediaQuery.of(context).size.width,
                color: Colors.grey[200],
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
