import 'package:flutter_test/flutter_test.dart';
import 'package:crash_pilot_demo/features/profile/user_model.dart';

void main() {
  test('UserModel.fromJson handles missing or null avatar_url gracefully', () {
    final Map<String, dynamic> jsonWithNullAvatar = {
      'id': '123',
      'name': 'John Doe',
      'avatar_url': null,
    };

    final user = UserModel.fromJson(jsonWithNullAvatar);
    expect(user.id, '123');
    expect(user.name, 'John Doe');
    expect(user.avatarUrl, '');
  });
}