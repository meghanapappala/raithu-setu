import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../services/app_storage.dart';
import 'role_selection_screen.dart';

class DemoVideoScreen extends StatefulWidget {
  final String selectedLanguage; // example: te, en, hi

  const DemoVideoScreen({
    super.key,
    required this.selectedLanguage,
  });

  @override
  State<DemoVideoScreen> createState() => _DemoVideoScreenState();
}

class _DemoVideoScreenState extends State<DemoVideoScreen> {
  late VideoPlayerController _controller;
  bool movedNext = false;

  String getVideoPath() {
    switch (widget.selectedLanguage) {
      case 'te':
        return 'assets/videos/demo_telugu.mp4';
      case 'hi':
        return 'assets/videos/demo_hindi.mp4';
      case 'ta':
        return 'assets/videos/demo_tamil.mp4';
      default:
        return 'assets/videos/demo_english.mp4';
    }
  }

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.asset(getVideoPath())
      ..initialize().then((_) {
        if (!mounted) return;
        setState(() {});
        _controller.play();
      });

    _controller.addListener(() {
      if (!movedNext &&
          _controller.value.isInitialized &&
          _controller.value.position >= _controller.value.duration &&
          !_controller.value.isPlaying) {
        finishDemo();
      }
    });
  }

  Future<void> finishDemo() async {
    if (!mounted) return;
    movedNext = true;

    // ✅ demo watched = true
    await AppStorage.setDemoWatched(true);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const RoleSelectionScreen(),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(
            child: _controller.value.isInitialized
                ? AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: VideoPlayer(_controller),
            )
                : const CircularProgressIndicator(color: Colors.white),
          ),

          /// ⏭ Skip Button
          Positioned(
            top: 50,
            right: 20,
            child: TextButton(
              onPressed: finishDemo,
              child: const Text(
                "Skip",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
