import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:product_test_api/data/models/comment_model.dart';
import 'package:product_test_api/helper/style.dart';

class BottomSheetWidget extends StatelessWidget {
  const BottomSheetWidget({super.key, required this.comments});

  final Comments comments;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.blueAccent,
                  child: Text(
                    comments.user?.fullName?.substring(0, 1) ?? "?",
                    style: poppinsW500.copyWith(
                        color: Colors.white, fontSize: 18),
                  ),
                ),
                const Gap(12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      comments.user?.fullName ?? '',
                      style: poppinsW500.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      "@${comments.user?.username ?? ''}",
                      style: poppinsW500.copyWith(
                        color: Colors.grey.shade600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Gap(16),
            Text(
              comments.body ?? '',
              style: poppinsW500.copyWith(fontSize: 15),
            ),
            const Gap(16),
            Row(
              children: [
                const Icon(Icons.favorite, size: 18, color: Colors.red),
                const SizedBox(width: 4),
                Text("${comments.likes} likes"),
              ],
            ),
            const Gap(20),
          ],
        ),
      ),
    );
  }
}
