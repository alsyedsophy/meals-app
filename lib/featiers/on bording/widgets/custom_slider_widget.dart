import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:meals_app/core/routing/app_routs.dart';
import 'package:meals_app/core/styling/app_assets.dart';
import 'package:meals_app/core/styling/app_colors.dart';
import 'package:meals_app/core/styling/app_text_style.dart';

class CustomSliderWidget extends StatefulWidget {
  const CustomSliderWidget({super.key});

  @override
  State<CustomSliderWidget> createState() => _CustomSliderWidgetState();
}

class _CustomSliderWidgetState extends State<CustomSliderWidget> {
  double currentIndex = 0;
  List<String> titles = [
    "Save Your Meals Ingredient",
    "Use Our AppThe Best Choice",
    " Our AppYour Ultimate Choicet",
  ];
  List<String> descriptions = [
    "Add Your Meals and its Ingredients and we will save it for you",
    "the best choice for your kitchen do not hesitate",
    "All the best restaurants and their top menus are ready for you",
  ];

  CarouselSliderController carouselSliderController =
      CarouselSliderController();
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400.h,
      width: 350.w,
      padding: EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withOpacity(0.9),
        borderRadius: BorderRadius.circular(48.r),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            CarouselSlider(
              carouselController: carouselSliderController,
              options: CarouselOptions(
                height: 200.h,
                viewportFraction: 1,
                onPageChanged: (index, reason) {
                  setState(() {
                    currentIndex = index.toDouble();
                  });
                },
              ),
              items: List.generate(titles.length, (index) {
                return Builder(
                  builder: (context) {
                    return SizedBox(
                      height: 252.h,
                      child: Column(
                        children: [
                          Text(
                            titles[index],
                            textAlign: TextAlign.center,
                            style: AppTextStyle.onBordTitleStyle,
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            descriptions[index],
                            textAlign: TextAlign.center,
                            style: AppTextStyle.onBordingSubtitleStyle,
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
            ),
            DotsIndicator(
              dotsCount: 3,
              position: currentIndex,
              decorator: DotsDecorator(
                size: const Size(24, 6),
                activeSize: const Size(24, 6),
                activeColor: AppColors.whiteColor,
                activeShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.r),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.r),
                ),
              ),
              onTap: (position) {
                carouselSliderController.animateToPage(position);
                setState(() {
                  currentIndex = position.toDouble();
                });
              },
            ),
            Spacer(),
            (currentIndex < 2)
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          GoRouter.of(
                            context,
                          ).pushReplacementNamed(AppRouts.homeScreen);
                        },
                        child: Text(
                          "Skip",
                          style: AppTextStyle.onBordingUnderStyle,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          currentIndex++;
                          carouselSliderController.animateToPage(
                            currentIndex.toInt(),
                          );
                          setState(() {});
                        },
                        child: Text(
                          "Next",
                          style: AppTextStyle.onBordingUnderStyle,
                        ),
                      ),
                    ],
                  )
                : InkWell(
                    onTap: () {
                      GoRouter.of(
                        context,
                      ).pushReplacementNamed(AppRouts.homeScreen);
                    },
                    child: Image.asset(AppAssets.arrow, width: 62.w),
                  ),
          ],
        ),
      ),
    );
  }
}
