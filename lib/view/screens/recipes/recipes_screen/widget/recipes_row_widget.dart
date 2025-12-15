import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/models/recipes_model.dart';
import 'package:product_test_api/helper/style.dart';

class RecipesRowWidget extends StatelessWidget {
  const RecipesRowWidget({super.key, required this.recipes});

  final Recipes recipes;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin:  EdgeInsets.all(12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 6,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CachedNetworkImage(
            imageUrl: recipes.image ?? '',
            height: 250,
            width: double.infinity,
            fit: BoxFit.cover,
            imageBuilder: (context, imageProvider) => Container(
              decoration: BoxDecoration(
                borderRadius:  BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                image: DecorationImage(
                  image: imageProvider,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            placeholder: (context, url) =>
            const Center(child: CircularProgressIndicator()),
            errorWidget: (context, url, error) =>
            const Icon(Icons.error),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                recipes.name ?? "",
                style: poppinsW700.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

               Gap(6),


              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    recipes.cuisine ?? "",
                    style:  poppinsW500.copyWith(
                        fontSize: 14, fontStyle: FontStyle.italic),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.orange[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      recipes.difficulty ?? "",
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )
                ],
              ),

              const Gap(8),

              // 🔹 Rating & Reviews
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 20),
                  Text("${recipes.rating ?? 0}"),
                  const Gap(10),
                  Text("(${recipes.reviewCount ?? 0} reviews)"),
                ],
              ),

               Divider(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _infoChip(Icons.schedule, "${recipes.prepTimeMinutes} min prep"),
                  _infoChip(Icons.restaurant, "${recipes.cookTimeMinutes} min cook"),
                  _infoChip(Icons.people, "${recipes.servings} servings"),
                ],
              ),

               Gap(16),

              Text(
                "Ingredients",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const Gap(6),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var item in recipes.ingredients ?? [])
                    Row(
                      children: [
                        const Icon(Icons.check_circle, size: 18, color: Colors.green),
                        const Gap(6),
                        Expanded(child: Text(item)),
                      ],
                    ),
                ],
              ),

               Gap(16),

              Text(
                "Instructions",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const Gap(6),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (int i = 0; i < (recipes.instructions?.length ?? 0); i++)
                    Padding(
                      padding:  EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("${i + 1}. ",
                              style:  poppinsW500.copyWith(fontWeight: FontWeight.bold)),
                          Expanded(child: Text(recipes.instructions![i])),
                        ],
                      ),
                    ),
                ],
              ),

               Gap(12),

              if (recipes.tags != null && recipes.tags!.isNotEmpty)
                Wrap(
                  spacing: 8,
                  children: [
                    for (var tag in recipes.tags!)
                      Chip(
                        label: Text(tag),
                        backgroundColor: Colors.blue[50],
                      ),
                  ],
                ),
            ],
          ).paddingAll(16),
        ],
      ),
    );
  }


  Widget _infoChip(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.blueGrey),
        const Gap(4),
        Text(text, style: poppinsW500.copyWith(fontSize: 13)),
      ],
    );
  }
}
