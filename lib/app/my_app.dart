
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/gen/font.gen.dart';
import 'package:product_test_api/routes/route_helpers.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'test',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: ThemeData.light().textTheme.apply(
          fontFamily: FontFamily.poppins,
        ),
      ),
      initialRoute: RouteHelpers.commonNavi,
      getPages: RouteHelpers.routes,
      defaultTransition: Transition.noTransition,
      locale: Locale('en', 'US'),
      fallbackLocale: const Locale('en', 'US'),

    );
  }
}


//https://github.com/giniyabhavya260-hub/shoppingapp.git
