// import 'dart:async';
// import 'dart:math' as math;

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:nn_hire_main/data/token.hive.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen>
//     with TickerProviderStateMixin {
//   late final AnimationController _controller = AnimationController(
//     duration: const Duration(seconds: 2),
//     vsync: this,
//   )..forward(); // start animation immediately

//   late final Animation<double> _scaleAnimation = Tween<double>(
//     begin: 0.5,
//     end: 1.0,
//   ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

//   late final Animation<double> _rotationAnimation = Tween<double>(
//     begin: 0.0,
//     end: 2 * math.pi,
//   ).animate(_controller);

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   void initState() {
//     super.initState();
//     Timer(const Duration(seconds: 3), () async {
//       final token = AuthLocalService.getToken();
//       if (token != null && token.isNotEmpty) {
//         Get.toNamed("/home");
//       } else {
//         Get.toNamed('/login');
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         body: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Spacer(),
//             // Center(
//             //   child: AnimatedBuilder(
//             //     animation: _controller,
//             //     builder: (context, child) {
//             //       return Transform.rotate(
//             //         angle: _rotationAnimation.value,
//             //         child: Transform.scale(
//             //           scale: _scaleAnimation.value,
//             //           child: child,
//             //         ),
//             //       );
//             //     },
//             //     child: Image.asset("assets/images/nnhireslogo.png"),
//             //   ),
//             // ),
//             const Spacer(),
//             const Text(
//               'NN Hire',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 25,
//                 color: Colors.black,
//               ),
//             ),
//           ],
//         ),
//       ),
//    );
//}
// // }import 'package:flutter/material.dart';import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:gif/gif.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen>
//     with TickerProviderStateMixin {
//   late GifController _gifController;
//   bool _isGifLoaded = false;
//   bool _isInitialized = false; // to ensure precache runs once

//   @override
//   void initState() {
//     super.initState();
//     _gifController = GifController(vsync: this);
//   }

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();

//     // Run once only
//     if (!_isInitialized) {
//       _isInitialized = true;
//     }
//     _gifController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnnotatedRegion<SystemUiOverlayStyle>(
//       value: const SystemUiOverlayStyle(statusBarColor: Colors.blue),
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         body: _isGifLoaded
//             ? SizedBox.expand(
//                 child: Gif(
//                   image: const AssetImage("assets/images/nova_logo.gif"),
//                   controller: _gifController,
//                   autostart: Autostart.loop,
//                   fit: BoxFit.cover, // Full screen
//                 ),
//               )
//             : const Center(
//                 child: CircularProgressIndicator(color: Colors.blue),
//               ),
//       ),
//     );
//   }
// }

// import 'dart:async';

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:gif/gif.dart';
// import 'package:nn_hire_main/data/token.hive.dart';
// import 'package:nn_hire_main/splash/splash.dart' as _gifController;

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen>
//     with TickerProviderStateMixin {
//   late GifController _gifController;

//   @override
//   void initState() {
//     super.initState();
//     _gifController = GifController(vsync: this);
//     Timer(const Duration(seconds: 3), () async {
//       final token = AuthLocalService.getToken();
//       if (token != null && token.isNotEmpty) {
//         Get.toNamed("/home");
//       } else {
//         Get.toNamed('/login');
//       }
//     });
//   }
//   }

//   @override
//   void dispose() {
//     _gifController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnnotatedRegion(
//       value: SystemUiOverlayStyle(statusBarColor: Colors.blue),

//       child: Scaffold(
//         backgroundColor: Color(0xFFE8F8FF),

//         body: Center(
//           child: Gif(
//             image: const AssetImage("assets/images/1.gif"),
//             height: 200,
//             width: 200,
//             controller: _gifController,

//             autostart:
//                 Autostart.loop, // ✅ this auto-plays without specifying frames
//           ),
//         ),
//       ),
//     );
//   }
// }
//}

// import 'package:flutter/material.dart';

// void main() {
//   runApp(MaterialApp(home: SplashScreen()));
// }

// class SplashScreen extends StatefulWidget {
//   @override
//   _SplashScreenState createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen>
//     with TickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _scaleAnimation;
//   late Animation<double> _imageShift;
//   late Animation<Offset> _textSlideAnimation;
//   late Animation<double> _textOpacity;

//   @override
//   void initState() {
//     super.initState();

//     _controller = AnimationController(
//       vsync: this,
//       duration: Duration(seconds: 3),
//     );

//     _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
//       CurvedAnimation(
//         parent: _controller,
//         curve: Interval(0.0, 0.5, curve: Curves.easeOut),
//       ),
//     );
//     _imageShift = Tween<double>(begin: 0, end: -30).animate(
//       CurvedAnimation(
//         parent: _controller,
//         curve: Interval(0.5, 0.7, curve: Curves.easeInOut),
//       ),
//     );

//     _textSlideAnimation = Tween<Offset>(begin: Offset(1, 0), end: Offset(0, 0))
//         .animate(
//           CurvedAnimation(
//             parent: _controller,
//             curve: Interval(0.7, 1.0, curve: Curves.easeOut),
//           ),
//         );

//     _textOpacity = Tween<double>(begin: 0, end: 1).animate(
//       CurvedAnimation(
//         parent: _controller,
//         curve: Interval(0.7, 1.0, curve: Curves.easeIn),
//       ),
//     );

//     _controller.forward();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           AnimatedBuilder(
//             animation: _controller,
//             builder: (context, child) {
//               return Align(
//                 alignment: Alignment.center,
//                 child: Transform.translate(
//                   offset: Offset(_imageShift.value, 0),
//                   child: Transform.scale(
//                     scale: _scaleAnimation.value,
//                     child: Image.asset(
//                       'assets/images/google.png',
//                       width: 100,
//                       height: 100,
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//           AnimatedBuilder(
//             animation: _controller,
//             builder: (context, child) {
//               return Align(
//                 alignment: Alignment.center,
//                 child: FractionalTranslation(
//                   translation: _textSlideAnimation.value,
//                   child: Opacity(
//                     opacity: _textOpacity.value,
//                     child: Padding(
//                       padding: EdgeInsets.only(left: 120),
//                       child: Text(
//                         'Welcome!',
//                         style: TextStyle(
//                           fontSize: 28,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:gif/gif.dart';
import 'package:nn_hire_main/data/token.hive.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late GifController _gifController;

  @override
  void initState() {
    super.initState();
    _gifController = GifController(vsync: this);

    Timer(const Duration(milliseconds: 3099), () async {
      final token = AuthLocalService.getToken();
      if (token != null && token.isNotEmpty) {
        Get.toNamed("/home");
      } else {
        Get.toNamed('/login');
      }
    });
  }

  @override
  void dispose() {
    _gifController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(statusBarColor: Color(0xFFE8F8FF)),
      child: Scaffold(
        backgroundColor: const Color(0xFFE8F8FF),
        body: Center(
          child: Gif(
            image: const AssetImage("assets/images/1.gif"),
            height: 200,
            width: 200,
            controller: _gifController,
            autostart: Autostart.loop, // ✅ safely loops GIF
          ),
        ),
      ),
    );
  }
}
