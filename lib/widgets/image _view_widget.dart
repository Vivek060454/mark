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

    // Check if the URL is a video
    final isVideo = widget.image.contains('.mp4') ||
        widget.image.contains('.mkv') ||
        widget.image.contains('.webm');

    if (isVideo) {
      _videoController = VideoPlayerController.network(widget.image)
        ..initialize().then((_) {
          setState(() {
            isVideoInitialized = true;
          });
        }).catchError((error) {
          print('Video initialization error: $error');
        });
    } else {
      _videoController = null;
    }
  }

  @override
  void dispose() {
    _videoController?.dispose(); // Dispose of the video controller
    super.dispose();
  }

  void _showVideoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          content: AspectRatio(
            aspectRatio: _videoController!.value.aspectRatio,
            child: Stack(
              children: [
                VideoPlayer(_videoController!),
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
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // Determine if the content URL is for an image
    final isImage = widget.image.contains('.png') ||
        widget.image.contains('.jpg') ||
        widget.image.contains('.jpeg') ||
        widget.image.contains('.svg');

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
                ? GestureDetector(
              onTap: () {
                _showVideoDialog(context);
              },
              child: Stack(
                children: [
                  squareNetworkCacheImgWidget(
                    imageUrl: '${widget.image}?frame=1',
                    height: 290.dp,
                    width: MediaQuery.of(context).size.width,
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.play_circle_outline,
                      size: 64,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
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
