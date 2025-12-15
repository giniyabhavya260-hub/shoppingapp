import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/helper/style.dart';
import 'package:product_test_api/view/screens/todos/todos_screen/controller/todos_controller.dart';
import 'package:product_test_api/view/screens/todos/todos_screen/widget/todos_row_widget.dart';

class TodosScreen extends StatelessWidget {
  const TodosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TodosController>(
      init: TodosController(todosRepo: Get.find()),
        builder: (TodosController controller){
        return Scaffold(
          appBar: AppBar(
            title: Text('Todos List',style: poppinsW700.copyWith(fontSize: 20),),
            centerTitle: true,
          ),
          body: controller.isLoading
        ? const Center(child: CircularProgressIndicator())
        :  ListView.builder(
              itemCount: controller.todosList.length,
              shrinkWrap: true,
              itemBuilder:(context, index){
                return TodosRowWidget(todos: controller.todosList[index], controller: controller,);
              }),
        );
        });
  }
}
