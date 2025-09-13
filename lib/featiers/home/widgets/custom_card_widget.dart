import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meals_app/core/styling/app_colors.dart';
import 'package:meals_app/core/styling/app_text_style.dart';

class CustomCardWidget extends StatelessWidget {
  const CustomCardWidget({
    super.key,
    required this.image,
    required this.text,
    required this.rate,
    required this.time,
    required this.onTap,
  });

  final String image;
  final String text;
  final double rate;
  final String time;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 176.h,

        decoration: BoxDecoration(color: AppColors.whiteColor),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CachedNetworkImage(
                imageUrl: image,
                width: 137.w,
                height: 106.h,
                fit: BoxFit.cover,
                errorWidget: (context, url, error) =>
                    Icon(Icons.error, color: Colors.red),
              ),
              SizedBox(
                width: 137,
                child: Text(
                  text,
                  maxLines: 1,
                  style: AppTextStyle.cardTitleStyle,
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.star,
                        color: AppColors.primaryColor,
                        size: 16.sp,
                      ),
                      Text(rate.toString()),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.alarm_outlined,
                        color: AppColors.primaryColor,
                        size: 16.sp,
                      ),
                      Text(time),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
