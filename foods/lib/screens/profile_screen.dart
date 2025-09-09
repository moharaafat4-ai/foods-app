import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../dio/user_provider.dart';
import '../services/auth_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final auth = Provider.of<AuthService>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text("الملف الشخصي")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              child: Text(userProvider.user?.email?.substring(0, 1) ?? ""),
            ),
            const SizedBox(height: 20),
            Text(
              userProvider.user?.email ?? "مستخدم غير معروف",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () async {
                await auth.signOut();
                userProvider.setUser(null);
                // ignore: use_build_context_synchronously
                Navigator.pushReplacementNamed(context, '/login');
              },
              child: const Text("تسجيل الخروج"),
            ),
          ],
        ),
      ),
    );
  }
}
