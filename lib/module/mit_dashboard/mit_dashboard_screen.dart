import 'package:flutter/material.dart';
import 'package:mark_app/widgets/custom_appBar.dart';
import 'package:video_player/video_player.dart';

class MitDashboardScreen extends StatefulWidget {
  const MitDashboardScreen({super.key});

  @override
  State<MitDashboardScreen> createState() => _MitDashboardScreenState();
}

class _MitDashboardScreenState extends State<MitDashboardScreen> {
  final TextEditingController controller = TextEditingController();
  VideoPlayerController? _videoPlayerController;

  @override
  void dispose() {
    super.dispose();
    _videoPlayerController?.dispose();
  }

  @override
  void initState() {
    super.initState();
    controller.text = "https://www.w3schools.com/html/mov_bbb.mp4";
  }

  void _playVideo(String url) {
    // Dispose of the previous controller if it exists
    _videoPlayerController?.dispose();

    // Create a new VideoPlayerController for the input URL
    _videoPlayerController = VideoPlayerController.network(url)
      ..initialize().then((_) {
        // Refresh the UI and play the video
        setState(() {});
        _videoPlayerController!.play();
      });
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: CustomAppBar(
        title: "Mit Dashboard Screen",
      ),
      body:  Padding(
        padding:  EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Input field for the URL
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'Enter video URL',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            // Button to play the video
            ElevatedButton(
              onPressed: () {
                String url = controller.text.trim();
                if (url.isNotEmpty) {
                  _playVideo(url);
                }
              },
              child: const Text('Go'),
            ),
            const SizedBox(height: 20),

            // Display the VideoPlayer if the video is ready
            _videoPlayerController != null &&
                _videoPlayerController!.value.isInitialized
                ? Expanded(
              child: AspectRatio(
                aspectRatio: _videoPlayerController!.value.aspectRatio,
                child: VideoPlayer(_videoPlayerController!),
              ),
            )
                : const Center(child: Text('Enter a URL to play a video')),
          ],
        ),
      ),
    );
  }
}
