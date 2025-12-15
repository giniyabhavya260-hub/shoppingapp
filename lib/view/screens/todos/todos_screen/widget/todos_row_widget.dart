import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:product_test_api/data/models/todos_model.dart';
import 'package:product_test_api/helper/style.dart';
import 'package:product_test_api/view/screens/todos/todos_screen/controller/todos_controller.dart';

class TodosRowWidget extends StatelessWidget {
  const TodosRowWidget({super.key, required this.todos, required this.controller});

  final Todos todos;
final TodosController controller;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(
              icon: Icon(
              todos.completed! ? Icons.check_circle : Icons.circle_outlined,
              color: todos.completed! ? Colors.green : Colors.grey,
              size: 28),
              onPressed: () => controller.toggleTodoCompletion(todos),
            ),
            Gap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    todos.todo!,
                    style: poppinsW700.copyWith(
                      fontSize: 16,
                      decoration: todos.completed!
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  Gap(6),
                  Text(
                    "User: ${todos.userId}",
                    style: poppinsW700.copyWith(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
