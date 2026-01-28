import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';

class NewOnboardingScreen extends StatelessWidget {
  const NewOnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const BackgroundVideo(), // Add video background
          // Overlay Container to darken the background
          _buildOverlay(size),
          _buildContent(size),
          _buildActionButtons(size, context),
        ],
      ),
    );
  }

  // Widget to create the dark overlay over the video
  Widget _buildOverlay(Size size) {
    return Container(
      width: size.width,
      height: size.height,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.5),
      ),
    );
  }

  // Widget to center and display the logo
  Widget _buildContent(Size size) {
    return Center(
      child: SvgPicture.asset(
        'assets/newOnboardingVideo/Trimify White.svg',
        fit: BoxFit.contain,
        height: size.height * 0.07, // Adjust size based on screen height
      ),
    );
  }

  // Widget to position the action buttons at the bottom
  Widget _buildActionButtons(Size size, BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.only(bottom: size.height * 0.06),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildActionButton(
              "Login",
              size,
              () {
                context.push(AppRoutes.LOGIN_SCREEN);
              },
            ),
            _buildActionButton(
              "SignUp",
              size,
              () {
                context.push(AppRoutes.GenderScreen);
              },
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to create each button
  Widget _buildActionButton(String text, Size size, VoidCallback onPressed) {
    return CustomeButton(
      text: text,
      onPressed: onPressed,
      // Use the passed callback
      horizontalPadding: size.width * 0.1,
      transparent: true,
      colour: Colors.white.withOpacity(0.25),
      borderColor: Colors.white,
      borderWidth: 1,
    );
  }
}

class BackgroundVideo extends StatefulWidget {
  const BackgroundVideo({Key? key}) : super(key: key);

  @override
  _BackgroundVideoState createState() => _BackgroundVideoState();
}

class _BackgroundVideoState extends State<BackgroundVideo> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    super.initState();
    _initializeVideoPlayer();
  }
  void _initializeVideoPlayer() {
    _controller = VideoPlayerController.asset('assets/newOnboardingVideo/introVideo.mp4')
      ..setLooping(true)
      ..setVolume(0);

    _initializeVideoPlayerFuture = _controller.initialize().then((_) {
      setState(() {
        _controller.play();
      });
    });
  }

  //
  // void _initializeVideoPlayer() {
  //   _controller =
  //       VideoPlayerController.asset('assets/newOnboardingVideo/introVideo.mp4')
  //         ..setLooping(true) // Make the video loop
  //         ..setVolume(0) // Mute the video (background music optional)
  //         ..initialize().then((_) {
  //           setState(() {
  //             _controller.play();
  //           });
  //         });
  //
  //   _initializeVideoPlayerFuture = _controller.initialize();
  // }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _initializeVideoPlayerFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return VideoPlayer(_controller); // Video Player as background
        } else {
          return const Center(
              child: CircularProgressIndicator()); // Loading indicator
        }
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose(); // Dispose of the controller when done
    super.dispose();
  }
}

// import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:video_player/video_player.dart';
//
// class NewOnboardingScreen extends StatelessWidget {
//   const NewOnboardingScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var size = MediaQuery.of(context).size;
//
//     return Scaffold(
//       body: Stack(
//         fit: StackFit.expand,
//         children: [
//           BackgroundVideo(), // Add video background
//           // Your other widgets for the onboarding screen
//
//           Container(
//               width: size.width,
//               height: size.height,
//               decoration: BoxDecoration(
//                 color: Colors.black.withOpacity(0.5),
//               )),
//           Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               SvgPicture.asset(
//                 'assets/newOnboardingVideo/Trimify White.svg',
//                 fit: BoxFit.contain,
//
//                 height: MediaQuery.of(context).size.height * 0.07, // Adjust size based on screen height
//               ),
//             ],
//           ),
//
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: Padding(
//               padding: EdgeInsets.only(bottom: size.height * 0.06),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   CustomeButton(
//                     text: "Login",
//                     onPressed: () {},
//                     horizontalPadding: size.width * 0.1,
//                     transparent: true,
//                     colour: Colors.white.withValues(alpha: 0.25),
//                     // Use a double value for alpha
//                     borderColor: Colors.white,
//                     borderWidth: 1,
//                   ),
//                   CustomeButton(
//                     text: "SignUp",
//                     onPressed: () {},
//                     horizontalPadding: size.width * 0.1,
//                     transparent: true,
//                     colour: Colors.white.withValues(alpha: 0.25),
//                     // Use a double value for alpha
//                     borderColor: Colors.white,
//                     borderWidth: 1,
//                   ),
//                 ],
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
//
// class BackgroundVideo extends StatefulWidget {
//   @override
//   _BackgroundVideoState createState() => _BackgroundVideoState();
// }
//
// class _BackgroundVideoState extends State<BackgroundVideo> {
//   late VideoPlayerController _controller;
//   late Future<void> _initializeVideoPlayerFuture;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // Initialize the video player controller with the video from assets
//     _controller =
//         VideoPlayerController.asset('assets/newOnboardingVideo/introVideo.mp4')
//           ..setLooping(true) // Make the video loop
//           ..setVolume(0) // Mute the video (background music optional)
//           ..initialize().then((_) {
//             // Once the video is initialized, play it automatically
//             setState(() {
//               _controller.play();
//             });
//           });
//
//     // Initialize the video player
//     _initializeVideoPlayerFuture = _controller.initialize();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder<void>(
//       future: _initializeVideoPlayerFuture,
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.done) {
//           return Stack(
//             fit: StackFit.expand,
//             children: [
//               // Video Player as Background
//               VideoPlayer(_controller),
//               // Add your other widgets here (e.g., onboarding text, buttons)
//             ],
//           );
//         } else {
//           // Show a loading indicator while the video is loading
//           return const Center();
//         }
//       },
//     );
//   }
//
//   @override
//   void dispose() {
//     super.dispose();
//     _controller.dispose(); // Make sure to dispose the controller when done
//   }
// }
