import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/helper/style.dart';
import 'package:product_test_api/view/screens/quotes/quotes_screen/controller/quotes_controller.dart';
import 'package:product_test_api/view/screens/quotes/quotes_screen/widget/quotes_row_widget.dart';

class QuotesScreen extends StatelessWidget {
  const QuotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<QuotesController>(
      init: QuotesController(quotesRepo: Get.find()),
        builder: (QuotesController controller){
        return Scaffold(
          appBar: AppBar(
            title: Text('Quotes List',style: poppinsW700.copyWith(fontSize: 20),),
            centerTitle: true,
          ),
          body:controller.isLoading
            ?Center(child: CircularProgressIndicator(),)
              :ListView.builder(
            itemCount: controller.quotesList.length,
              shrinkWrap: true,
              itemBuilder: (context , index){
              return QuotesRowWidget(quotes: controller.quotesList[index]);
            })
        );
        });
  }
}
