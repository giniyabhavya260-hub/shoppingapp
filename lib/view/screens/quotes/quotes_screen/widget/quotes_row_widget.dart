import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:product_test_api/data/models/quotes_model.dart';
import 'package:product_test_api/helper/style.dart';

class QuotesRowWidget extends StatelessWidget {
  const QuotesRowWidget({super.key, required this.quotes});

  final Quotes quotes;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin:  EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "\"${quotes.quote}\"",
              style: poppinsW600.copyWith(
                fontSize: 16,
                fontStyle: FontStyle.italic,
              ),
            ),
            Gap(8),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                "- ${quotes.author}",
                style: poppinsW600.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[700],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
