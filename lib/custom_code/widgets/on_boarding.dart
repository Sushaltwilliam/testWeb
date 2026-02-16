// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:introduction_screen/introduction_screen.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '/index.dart';

class OnBoarding extends StatefulWidget {
  const OnBoarding({
    Key? key,
    this.width,
    this.height,
  }) : super(key: key);

  final double? width;
  final double? height;

  @override
  _OnBoardingState createState() => _OnBoardingState();
}

class _OnBoardingState extends State<OnBoarding> {
  final introKey = GlobalKey<IntroductionScreenState>();

  Widget _buildImage(int id, [double width = 350]) {
    String webUrl = FFAppConstants.weburl;
    // print("https://$webUrl/web/image?model=screen.image&id=$id&field=image");
    return Image.network(
      'https://$webUrl/web/image?model=screen.image&id=$id&field=image',
      width: width,
    );
  }

  @override
  Widget build(BuildContext context) {
    var pageDecoration = PageDecoration(
      titleTextStyle: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          fontFamily: 'Poppins',
          color: FlutterFlowTheme.of(context).textHead),
      bodyTextStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          fontFamily: 'Poppins',
          color: FlutterFlowTheme.of(context).textHead),
      bodyPadding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
      pageColor: Colors.white,
      imagePadding: EdgeInsets.zero,
    );

    return IntroductionScreen(
      key: introKey,
      globalBackgroundColor: Colors.white,
      allowImplicitScrolling: true,
      infiniteAutoScroll: false,
      pages: [
        PageViewModel(
          title: "",
          body: "Earn more with Incentives - Boost Your Income ",
          image: _buildImage(13),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "",
          body: "Negotiate Your Fare - Get the Best Deals",
          image: _buildImage(14),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "",
          body: "No Suspension and No Cancellations - Drive with Confidence",
          image: _buildImage(15),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "",
          body: "Only 5% Commission - Maximize Your Earnings",
          image: _buildImage(16),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "",
          body: "Ride Anywhere, Anytime - No Mandatory Hours",
          image: _buildImage(17),
          decoration: pageDecoration,
        ),
      ],
      onDone: () => {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PermissionRequiredWidget(),
          ),
        ),
      },

      onSkip: () => {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PermissionRequiredWidget(),
          ),
        ),
      },

      showSkipButton: true,
      skipOrBackFlex: 0,
      nextFlex: 0,
      showBackButton: false,
      //rtl: true, // Display as right-to-left
      back: const Icon(Icons.arrow_back),
      skip: Text('Skip',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          )),
      next: Icon(
        Icons.arrow_forward,
        color: Colors.white,
      ),
      done: Text('Done',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          )),
      curve: Curves.fastLinearToSlowEaseIn,
      controlsMargin: const EdgeInsets.all(16),
      controlsPadding: const EdgeInsets.fromLTRB(8.0, 4.0, 8.0, 4.0),
      dotsDecorator: const DotsDecorator(
        size: Size(10.0, 10.0),
        color: Color(0xFFBDBDBD),
        activeSize: Size(22.0, 10.0),
        activeColor: Color.fromARGB(255, 255, 255, 255),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0)),
        ),
      ),
      dotsContainerDecorator: ShapeDecoration(
        color: FlutterFlowTheme.of(context).buttonGreen,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
        ),
      ),
    );
  }
}
