import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class showvideo extends StatefulWidget {
  final String videoURL;
  const showvideo({required this.videoURL, Key? key}) : super(key: key);

  @override
  State<showvideo> createState() => _showvideoState();
}

class _showvideoState extends State<showvideo> {
  var height, width;
  late VideoPlayerController _controller;
  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoURL))
      ..initialize().then((_) {});
  }

  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return Scaffold(
        body: Container(
      child: Stack(
        children: [
          _controller.value.isInitialized
              ? Center(
                  child: AspectRatio(
                    aspectRatio: 16 / 22,
                    child: VideoPlayer(_controller),
                  ),
                )
              : Container(
                  color: Colors.black,
                ),
          Center(
            child: Container(
              child: FloatingActionButton(
                backgroundColor: Colors.black,
                mini: true,
                elevation: 50,
                highlightElevation: 50,
                onPressed: () {
                  setState(() {
                    _controller.value.isPlaying
                        ? _controller.pause()
                        : _controller.play();
                  });
                },
                child: Icon(
                  _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
                  color: Colors.white,
                ),
              ),
            ),
          )
        ],
      ),
    ));
  }
}
