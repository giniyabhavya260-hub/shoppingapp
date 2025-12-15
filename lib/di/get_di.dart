import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/network/dio_client.dart';
import 'package:product_test_api/data/repository/cart_repo.dart';
import 'package:product_test_api/data/repository/comment_repo.dart';
import 'package:product_test_api/data/repository/login_repo.dart';
import 'package:product_test_api/data/repository/post_repo.dart';
import 'package:product_test_api/data/repository/product_repo.dart';
import 'package:product_test_api/data/repository/quotes_repo.dart';
import 'package:product_test_api/data/repository/recipes_repo.dart';
import 'package:product_test_api/data/repository/todos_repo.dart';
import 'package:product_test_api/data/repository/user_repo.dart';

Future<void> init() async {
  Get.lazyPut(() => DioClient(Dio()));
  Get.lazyPut(() => ProductRepo(Get.find()), fenix: true);
 Get.lazyPut(() => UserRepo(Get.find()), fenix: true);
 Get.lazyPut(() => CartRepo(Get.find()), fenix: true);
 Get.lazyPut(() => LoginRepo(Get.find()), fenix: true);
 Get.lazyPut(() => PostRepo(Get.find()), fenix: true);
 Get.lazyPut(() => CommentRepo(Get.find()), fenix: true);
 Get.lazyPut(() => TodosRepo(Get.find()), fenix: true);
 Get.lazyPut(() =>  QuotesRepo(Get.find()), fenix: true);
 Get.lazyPut(() =>  RecipesRepo(Get.find()), fenix: true);

}
