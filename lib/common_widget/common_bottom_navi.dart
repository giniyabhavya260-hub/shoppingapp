import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/routes/route_helpers.dart';

class CommonBottomNavi extends StatefulWidget {
  const CommonBottomNavi({super.key});

  @override
  State<CommonBottomNavi> createState() => _CommonBottomNaviState();
}

class _CommonBottomNaviState extends State<CommonBottomNavi> {
  int selectedIndex = 0;

  final List<String> routes = [
    RouteHelpers.productScreen,
    RouteHelpers.postScreen,
    RouteHelpers.userScreen,
    RouteHelpers.todosScreen,

  ];

  void onItemTap(int index) {
      setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Navigator(
        key: GlobalKey<NavigatorState>(),
        onGenerateRoute: (settings) {
          return GetPageRoute(
            settings: settings,
            page: () => GetPageBuilder.buildPage(routes[selectedIndex]),
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white54,
        fixedColor: Colors.blue,
        currentIndex: selectedIndex,
        onTap: onItemTap,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.image_search),
            label: "Post",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "user",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.work),
            label: "Todos",
          ),
        ],
      ),
    );
  }
}

class GetPageBuilder {
  static Widget buildPage(String routeName) {
    final page = RouteHelpers.routes
        .firstWhere((r) => r.name == routeName)
        .page();
    return page;
  }
}
