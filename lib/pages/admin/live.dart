// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';
class Live extends StatefulWidget {
  final String? youtubeURL;
  const Live(this.youtubeURL);

  @override
  State<Live> createState() => _LiveState();
}

class _LiveState extends State<Live> {
  late YoutubePlayerController _controller;
  // GET() async {
  //   User? user = FirebaseAuth.instance.currentUser;
  //   var var1 = await FirebaseFirestore.instance
  //       .collection("admin")
  //       .doc(user?.uid)
  //       .get();
  //   print(var1.data()!['phone']);
  // }
  @override
  void initState(){
    _controller = YoutubePlayerController(
        initialVideoId:
        YoutubePlayerController.convertUrlToId(widget.youtubeURL!)!,
    params: const YoutubePlayerParams(
      loop: true,
      color: 'transparent',
      desktopMode: true,
      strictRelatedVideos: true,
      showFullscreenButton: !kIsWeb,
    )
    );
    super.initState();
  }
  @override
  Widget build(BuildContext context) {

    final screenSize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Streaming'),
      ),
      body: SizedBox(
        height: kIsWeb ? screenSize.height / 1.13 : screenSize.height,
        width:screenSize.width,
        child: YoutubePlayerControllerProvider(
          controller: _controller,
          child: YoutubePlayerIFrame(controller: _controller,),
        ),

      ),
    );
  }
}
