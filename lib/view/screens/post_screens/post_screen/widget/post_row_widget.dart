import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/models/post_model.dart';
import 'package:product_test_api/helper/style.dart';

class PostRowWidget extends StatelessWidget {
  const PostRowWidget({super.key, required this.posts, required this.onPressed});

  final Posts posts;
  final Function(Posts) onPressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin:  EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      elevation: 10,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            posts.title ?? "",
            style: poppinsW500.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Gap(6),
          Container(
            margin: EdgeInsets.only(
              right: 25,
              left: 25
            ),
            child: Text(
              posts.body ?? "",
              maxLines:ZLibOption.maxLevel,
              overflow: TextOverflow.ellipsis,
              style: poppinsW500.copyWith(
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
          ),
          Gap(20),
            Wrap(
              spacing: 6,
              children: posts.tags!
                  .map(
                    (tag) => Chip(
                  label: Text(tag),
                  backgroundColor: Colors.blue.shade50,
                ),
              ).toList(),
            ),
          Gap(20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                   Icon(Icons.thumb_up, size: 18, color: Colors.green),
                  Gap(4),
                  Text("${posts.reactions?.likes ?? 0}"),
                  Gap(12),
                   Icon(Icons.thumb_down, size: 18, color: Colors.red),
                  Gap(4),
                  Text("${posts.reactions?.dislikes ?? 0}"),
                  IconButton(onPressed: ()=> onPressed.call(posts),
                    icon: Icon(Icons.comment, size: 18, color: Colors.green),),
                ],
              ),
              Row(
                children: [
                   Icon(Icons.remove_red_eye, size: 18, color: Colors.blueGrey),
                  Gap(4),
                  Text("${posts.views ?? 0} views"),
                ],
              ),
            ],
          ),
        ],
      ).paddingAll(15)
    );
  }
}
