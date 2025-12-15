import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:product_test_api/data/models/user_model.dart';
import 'package:product_test_api/helper/style.dart';

class UserRowWidget extends StatelessWidget {
  final Users users;
  final Function (Users) onTap;
  final Function (Users) onPressed;
  const UserRowWidget({super.key, required this.users,required this.onTap, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=> onTap.call(users),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              CachedNetworkImage(
                imageUrl:users.image ?? '',
                imageBuilder: (context, imageProvider) => Container(
                  width: 60,
                  height: 60,
                  margin: EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    color: Colors.white12,
                      shape: BoxShape.circle,
                    image: DecorationImage(image: imageProvider, fit: BoxFit.cover),

                  ),
                ),
                placeholder: (context, url) => CircularProgressIndicator(),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
              Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${users.firstName} ${users.lastName}",
                      style: poppinsW700.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Gap(4),
                    Text(users.email ?? "",maxLines: 1,),
                    Gap(4),
                    Text(users.phone ?? ""),
                    Gap(4),
                    if (users.company != null)
                      Text(
                        users.company!.name ?? "",
                        style:poppinsW600.copyWith(color: Colors.grey),
                      ),
                    Align(
                      alignment: Alignment.centerRight,
                      child:IconButton(onPressed: () => onPressed.call(users),
                          icon: Icon(Icons.receipt)),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
