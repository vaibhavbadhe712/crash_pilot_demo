import 'package:flutter/material.dart';
import 'package:crash_pilot_demo/features/profile/user_model.dart';
import 'package:crash_pilot_demo/features/profile/user_repository.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final UserRepository _repository = UserRepository();
  UserModel? _user;

  void _loadFromApi(Map<String, dynamic> payload) {
    setState(() {
      _user = _repository.parseProfileResponse(payload);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_user?.name ?? 'Guest User'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => _loadFromApi({
                'id': 'u_101',
                'name': 'Vaibhav',
                'avatar_url': null,
              }),
              child: const Text('Simulate Backend Null Payload'),
            ),
          ],
        ),
      ),
    );
  }
}
