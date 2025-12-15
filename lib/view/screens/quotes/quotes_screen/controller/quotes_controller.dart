import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/models/quotes_model.dart';
import 'package:product_test_api/data/repository/quotes_repo.dart';

class QuotesController extends GetxController{
  QuotesController({required this.quotesRepo});

  final QuotesRepo quotesRepo;
  bool  isLoading = false;
  List<Quotes> quotesList= [];
  @override
  void onInit() {
    super.onInit();
    getQuotes();
  }

  Future<void> getQuotes() async {
    try {
      isLoading = true;

      update();
      final QuotesModel  quotesModel = await quotesRepo.fetchQuotes();
      quotesList = quotesModel.quotes ?? [];
    } catch (e) {
      debugPrint("Error fetching products: $e");

    } finally {
      isLoading = false;
      update();
    }
  }
}