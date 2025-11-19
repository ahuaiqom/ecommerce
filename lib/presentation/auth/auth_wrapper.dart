import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:ecommerce/providers/auth_provider.dart';
import 'package:ecommerce/presentation/home/home_page.dart';
import 'package:ecommerce/presentation/auth/login_page.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    // Bisa tambahkan splash / loading di sini
    if (auth.isLoading && auth.currentUser == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (auth.currentUser != null) {
      // user sudah login
      return const HomePage();
    } else {
      // belum login
      return const SignInPage();
    }
  }
}
