import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/common_widget/common_bottom_navi.dart';
import 'package:product_test_api/view/screens/cart/cart_screen/cart_screen.dart';
import 'package:product_test_api/view/screens/cart/carts_detail_screen/cart_detail_screen.dart';
import 'package:product_test_api/view/screens/comment/comment_screen/comment_screen.dart';
import 'package:product_test_api/view/screens/login_screen/login_screen.dart';
import 'package:product_test_api/view/screens/post_screens/post_screen/post_screen.dart';
import 'package:product_test_api/view/screens/products/product/product_screen.dart';
import 'package:product_test_api/view/screens/products/product_detail_screen/product_detail_screen.dart';
import 'package:product_test_api/view/screens/quotes/quotes_screen/quotes_screen.dart';
import 'package:product_test_api/view/screens/recipes/recipes_screen/recipes_screen.dart';
import 'package:product_test_api/view/screens/todos/todos_screen/todos_screen.dart';
import 'package:product_test_api/view/screens/users/user_detail/user_detail_screen.dart';
import 'package:product_test_api/view/screens/users/user_screen/user_screen.dart';


class RouteHelpers {
  static const String productScreen = '/productScreen';
  static const String productDetailScreen = '/productDetailScreen';
  static const String userScreen = '/userScreen';
  static const String commonNavi = '/commonNavi';
  static const String userDetailScreen = '/userDetailScreen';
  static const String cartScreen = '/cartScreen';
  static const String cartDetailScreen = '/cartDetailScreen';
  static const String loginScreen = '/loginScreen';
  static const String postScreen = '/postScreen';
  static const String commentScreen = '/commentScreen';
  static const String todosScreen = '/todosScreen';
  static const String quotesScreen = '/quotesScreen';
  static const String recipesScreen = '/recipesScreen';

  static List<GetPage<dynamic>> routes = <GetPage<dynamic>>[
    GetPage<dynamic>(
      name: productScreen,
      page: () => getRoute(ProductScreen()),
    ),
    GetPage<dynamic>(
      name: productDetailScreen,
      page: () => getRoute(ProductDetailScreen()),
    ),
    GetPage<dynamic>(
      name: userScreen,
      page: () => getRoute(UserScreen()),
    ),
    GetPage<dynamic>(
      name: commonNavi,
      page: () => getRoute(CommonBottomNavi()),
    ),
    GetPage<dynamic>(
      name: userDetailScreen,
      page: () => getRoute(UserDetailScreen()),
    ),
    GetPage<dynamic>(
      name: cartScreen,
      page: () => getRoute(CartScreen()),
    ),
    GetPage<dynamic>(
      name: cartDetailScreen,
      page: () => getRoute(CartDetailScreen()),
    ),
    GetPage<dynamic>(
      name: loginScreen,
      page: () => getRoute(LoginScreen()),
    ),
    GetPage<dynamic>(
      name: postScreen,
      page: () => getRoute(PostScreen()),
    ),
    GetPage<dynamic>(
      name: commentScreen,
      page: () => getRoute(CommentScreen()),
    ),
    GetPage<dynamic>(
      name: todosScreen,
      page: () => getRoute(TodosScreen()),
    ),
    GetPage<dynamic>(
      name: quotesScreen,
      page: () => getRoute(QuotesScreen()),
    ),
    GetPage<dynamic>(
      name: recipesScreen,
      page: () => getRoute(RecipesScreen()),
    ),
  ];

  static Widget getRoute(final Widget navigateTo) {
    return navigateTo;
  }
}
