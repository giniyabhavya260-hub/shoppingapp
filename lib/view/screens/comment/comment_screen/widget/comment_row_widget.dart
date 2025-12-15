import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:product_test_api/data/models/comment_model.dart';
import 'package:product_test_api/helper/style.dart';

class CommentRowWidget extends StatelessWidget {
  const CommentRowWidget({super.key, required this.comments});

  final Comments comments;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        comments.user?.fullName ?? '',
                        style:poppinsW500.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Gap(6),
                      Text(
                        "@${comments.user?.username ?? ''}",
                        style: poppinsW500.copyWith(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  Gap(6),
                  Text(
                    comments.body ?? '',
                    style: poppinsW500.copyWith(fontSize: 14),
                  ),
                  Gap(8),
                  Row(
                    children: [
                      const Icon(Icons.favorite, size: 16, color: Colors.red),
                      const SizedBox(width: 4),
                      Text("${comments.likes}"),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
