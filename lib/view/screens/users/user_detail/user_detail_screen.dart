import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:product_test_api/helper/style.dart';
import 'package:product_test_api/view/screens/users/user_detail/controller/user_detail_controller.dart';

class UserDetailScreen extends StatelessWidget {
  const UserDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserDetailController>(
      init: UserDetailController(userRepo: Get.find()),
      builder: (UserDetailController controller) {
        final  user = controller.users;

        if (controller.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (user == null) {
          return const Scaffold(
            body: Center(child: Text("No user details found")),
          );
        }

        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.lightBlueAccent,
            title: Text("${user.firstName} ${user.lastName}",style: poppinsW700.copyWith(fontSize: 20),),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CachedNetworkImage(
                  imageUrl: user.image ?? '',
                  imageBuilder: (context, imageProvider) => Container(
                    width: 100,
                    height: 100,
                    margin: EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      color: Colors.white12,
                      shape: BoxShape.circle,
                      image: DecorationImage(image: imageProvider, fit: BoxFit.cover),

                    ),
                  ),
                  placeholder: (context, url) => CircularProgressIndicator(),
                  errorWidget: (context, url, error) => CircleAvatar(radius: 60, child: Icon(Icons.error)),
                ),
                Gap(12),
                Text(
                  "${user.firstName} ${user.lastName}",
                  style: poppinsW700.copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (user.role != null)
                  Text(user.role!,
                      style: poppinsW700.copyWith(color: Colors.grey)),

                 Divider(height: 32),

                _cateSection("Basic Info", [
                  _infoRow("Username", user.username),
                  _infoRow("Gender", user.gender),
                  _infoRow("Age", "${user.age}"),
                  _infoRow("Birth Date", user.birthDate),
                  _infoRow("Blood Group", user.bloodGroup),
                  _infoRow("Eye Color", user.eyeColor),
                  _infoRow("Height", "${user.height} cm"),
                  _infoRow("Weight", "${user.weight} kg"),
                ]),

                _cateSection("Contact", [
                  _infoRow("Email", user.email),
                  _infoRow("Phone", user.phone),
                  _infoRow("IP Address", user.ip),
                  _infoRow("Mac Address", user.macAddress),
                ]),

                if (user.address != null)
                  _cateSection("Address", [
                    _infoRow("City", user.address?.city),
                    _infoRow("State", user.address?.state),
                    _infoRow("Country", user.address?.country),
                    _infoRow("Postal Code", user.address?.postalCode),
                  ]),

                _cateSection("Company", [
                    _infoRow("Name", user.company?.name),
                    _infoRow("Department", user.company?.department),
                    _infoRow("Title", user.company?.title),
                  ]),


                _cateSection("Bank", [
                    _infoRow("Card Type", user.bank?.cardType),
                    _infoRow("Card Number", user.bank?.cardNumber),
                    _infoRow("IBAN", user.bank?.iban),
                  ]),


                _cateSection("Other", [
                  _infoRow("University", user.university),
                  _infoRow("SSN", user.ssn),
                  _infoRow("EIN", user.ein),
                  _infoRow("User Agent", user.userAgent),
                ]),
              ],
            ).paddingAll(16.0)
          ),
        );
      },
    );
  }

  Widget _cateSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style:poppinsW700.copyWith(
                fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
        Gap(8),
        ...children,
         Divider(height: 32),
      ],
    );
  }

  Widget _infoRow(String label, String? value) {
    if (value == null || value.isEmpty) return  SizedBox.shrink();
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$label: ",
              style:
              poppinsW700.copyWith(fontWeight: FontWeight.bold, fontSize: 14)),
          Expanded(
            child: Text(value, style:poppinsW400.copyWith(fontSize: 14)),
          ),
        ],
      ),
    );
  }
}
