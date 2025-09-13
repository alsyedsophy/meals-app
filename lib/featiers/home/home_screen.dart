import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meals_app/core/styling/app_assets.dart';
import 'package:meals_app/core/styling/app_colors.dart';
import 'package:meals_app/core/styling/app_text_style.dart';
import 'package:meals_app/featiers/home/db%20helper/db_helper.dart';
import 'package:meals_app/featiers/home/widgets/custom_card_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    DBHelper dbHelper = DBHelper.instance;
    dbHelper.getMeals().then((meal) {
      log(meal.toString());
    });
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Image.asset(
                AppAssets.welcome,
                width: double.infinity,
                height: 300.h,
                fit: BoxFit.cover,
              ),
              Positioned(
                top: 70,
                left: 30,
                child: SizedBox(
                  height: 120.h,
                  width: 200.w,
                  child: Text(
                    "Welcome Add A New Recet",
                    style: AppTextStyle.onBordTitleStyle,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 29.h),

          Padding(
            padding: EdgeInsets.only(left: 16.w),
            child: Text("Your Food", style: AppTextStyle.cardTitleStyle),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24, right: 24, left: 24),
              child: FutureBuilder(
                future: dbHelper.getMeals(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColor,
                      ),
                    );
                  }
                  if (!snapshot.hasData) {
                    return Center(child: Text("Not Data has"));
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text(snapshot.error.toString()));
                  } else {
                    return GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 44,
                        crossAxisSpacing: 22,
                        childAspectRatio: 0.9,
                      ),
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        final meal = snapshot.data![index];
                        return CustomCardWidget(
                          onTap: () {},
                          image: meal.image,
                          text: meal.title,
                          rate: meal.rate,
                          time: meal.time,
                        );
                      },
                    );
                  }
                },
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        shape: CircleBorder(),
        backgroundColor: AppColors.primaryColor,
        child: Icon(Icons.add, size: 30, color: AppColors.whiteColor),
      ),
    );
  }
}
