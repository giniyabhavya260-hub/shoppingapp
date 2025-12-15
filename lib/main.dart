import 'package:flutter/material.dart';
import 'package:product_test_api/app/my_app.dart';
import 'package:product_test_api/di/get_di.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(const MyApp());
}

