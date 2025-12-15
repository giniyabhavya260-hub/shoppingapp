import 'package:flutter/material.dart';
import 'package:product_test_api/helper/style.dart';

class CategoryRowWidget extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final Function(String) onTap;

  const CategoryRowWidget({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: categories.map((category) {
          final isSelected = selectedCategory == category;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child:GestureDetector(
              onTap: () => onTap(category),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.blue : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: isSelected
                      ? [BoxShadow(color: Colors.blue.withOpacity(0.3), blurRadius: 6)]
                      : [],
                ),
                child: Text(
                  category,
                  style: poppinsW500.copyWith(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              ),
            )

          );
        }).toList(),
      ),
    );
  }
}
