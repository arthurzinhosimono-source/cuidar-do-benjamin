
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerTipsScreen extends StatefulWidget {
  final String title;
  final String videoPath;

  const VideoPlayerTipsScreen({
    super.key,
    required this.title,
    required this.videoPath,
  });

  @override
  State<VideoPlayerTipsScreen> createState() =>
      _VideoPlayerTipsScreenState();
}

class _VideoPlayerTipsScreenState
    extends State<VideoPlayerTipsScreen> {

  late VideoPlayerController controller;
  late Future<void> initializeVideo;

  @override
  void initState() {
    super.initState();

    controller = VideoPlayerController.asset(
      widget.videoPath,
    );

    initializeVideo = controller.initialize();

    controller.setLooping(false);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),

            FutureBuilder<void>(
              future: initializeVideo,
              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError ||
                    !controller.value.isInitialized) {
                  return const Text(
                    'Não foi possível carregar o vídeo.',
                  );
                }

                return Column(
                  children: [
                    AspectRatio(
                      aspectRatio:
                          controller.value.aspectRatio,
                      child: VideoPlayer(controller),
                    ),

                    VideoProgressIndicator(
                      controller,
                      allowScrubbing: true,
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                      ),
                    ),

                    IconButton(
                      iconSize: 55,
                      color: const Color(0xFF7138A8),
                      icon: Icon(
                        controller.value.isPlaying
                            ? Icons.pause_circle
                            : Icons.play_circle,
                      ),
                      onPressed: () {
                        setState(() {
                          if (controller.value.isPlaying) {
                            controller.pause();
                          } else {
                            controller.play();
                          }
                        });
                      },
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 20),

            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF7138A8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
