  import 'package:flutter/material.dart';
  import 'package:get/get.dart';
  import 'package:product_test_api/data/models/todos_model.dart';
  import 'package:product_test_api/data/repository/todos_repo.dart';

  class TodosController extends  GetxController{
    TodosController({required this.todosRepo});
    final TodosRepo todosRepo;
    List<Todos> todosList =[];
    bool  isLoading = false;
    @override
    void onInit() {
      super.onInit();
      getTodos();
    }

    Future<void> getTodos() async {
      try {
        isLoading = true;

        update();
        final TodosModel todosModel = await todosRepo.fetchTodos();
        todosList = todosModel.todos ?? [];
      } catch (e) {
        debugPrint("Error fetching products: $e");

      } finally {
        isLoading = false;
        update();
      }
    }

    Future<void> toggleTodoCompletion(Todos todos) async {

      todos.completed = !(todos.completed ?? false);
      update();

      try {
        final updatedTodo = await todosRepo.updateTodo(todos.id!, todos.completed!);

        final index = todosList.indexWhere((t) => t.id == updatedTodo.id);
        if (index != -1) {
          todosList[index] = updatedTodo ;
        }
        update();
      } catch (e) {
        debugPrint("Error fetching products: $e");
      }
    }
  }