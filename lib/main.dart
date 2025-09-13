import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meals_app/core/routing/route_generat_config.dart';
import 'package:meals_app/core/styling/app_assets.dart';
import 'package:meals_app/featiers/home/data/meal_model.dart';
import 'package:meals_app/featiers/home/db%20helper/db_helper.dart';
import 'package:meals_app/featiers/on%20bording/services/on_bording_services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // DBHelper dbHelper = DBHelper.instance;
  // dbHelper.insertMeal(
  //   MealModel(
  //     title: "Burger",
  //     image:
  //         "https://www.foodandwine.com/thmb/DI29Houjc_ccAtFKly0BbVsusHc=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/crispy-comte-cheesburgers-FT-RECIPE0921-6166c6552b7148e8a8561f7765ddf20b.jpg",
  //     description: "description burger",
  //     rate: 4.9,
  //     time: '20-30',
  //   ),
  // );
  // dbHelper.insertMeal(
  //   MealModel(
  //     title: "pasta",
  //     image:
  //         "https://cdn77-s3.lazycatkitchen.com/wp-content/uploads/2021/10/roasted-tomato-sauce-portion-800x1200.jpg",
  //     description: "description burger",
  //     rate: 4.9,
  //     time: "20-30",
  //   ),
  // );
  // dbHelper.insertMeal(
  //   MealModel(
  //     title: "breakfast",
  //     image:
  //         "https://thumbs.dreamstime.com/b/breakfast-bacon-eggs-pancakes-toast-delicous-home-style-crispy-coffee-orange-juice-49174170.jpg",
  //     description: "description burger",
  //     rate: 4.9,
  //     time: "20-30",
  //   ),
  // );
  await OnBordingServices.initializeSharedPrefrenceStorage();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      builder: (context, child) {
        return MaterialApp.router(
          title: 'Meals App',
          debugShowCheckedModeBanner: false,
          routerConfig: RouteGeneratConfig.goRouter,
        );
      },
    );
  }
}
