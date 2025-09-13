import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:meals_app/core/routing/app_routs.dart';
import 'package:meals_app/core/styling/app_assets.dart';
import 'package:meals_app/featiers/on%20bording/services/on_bording_services.dart';
import 'package:meals_app/featiers/on%20bording/widgets/custom_slider_widget.dart';

class OnBordingScreen extends StatefulWidget {
  const OnBordingScreen({super.key});

  @override
  State<OnBordingScreen> createState() => _OnBordingScreenState();
}

class _OnBordingScreenState extends State<OnBordingScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      bool isFirstTime = OnBordingServices.isFirstTime();
      OnBordingServices.setFirstTime();
      if (isFirstTime == false) {
        GoRouter.of(context).pushReplacementNamed(AppRouts.homeScreen);
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            AppAssets.onBording,
            width: width,
            height: height,
            fit: BoxFit.cover,
          ),
          Positioned(
            bottom: 40.h,
            right: 32.w,
            left: 32.w,
            child: CustomSliderWidget(),
          ),
        ],
      ),
    );
  }
}
