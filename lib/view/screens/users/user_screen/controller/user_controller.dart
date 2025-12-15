
import 'package:get/get.dart';
import 'package:product_test_api/data/models/user_model.dart';
import 'package:product_test_api/data/repository/user_repo.dart';

class UserController extends GetxController{
  UserController({required this.userRepo});

  final UserRepo userRepo;

  List<Users> userList=[];
   Users? users;

  bool isLoading = false;
  var errorMessage = '';

  @override
  void onInit() {

    super.onInit();
    fetchUsers();

  }
  Future<void> fetchUsers() async {
    try {
      isLoading = true;
      errorMessage = '';
        update();
       userList = await userRepo.fetchUser();

    } catch (e) {
      errorMessage = "Something went wrong: $e";
    } finally {
      isLoading = false;
      update();
    }
  }

}