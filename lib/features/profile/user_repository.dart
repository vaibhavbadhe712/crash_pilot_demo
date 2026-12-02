import 'package:crash_pilot_demo/features/profile/user_model.dart';

class UserRepository {
  UserModel parseProfileResponse(Map<String, dynamic> apiResponse) {
    return UserModel.fromJson(apiResponse);
  }
}
