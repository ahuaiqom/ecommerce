import 'package:device_preview/device_preview.dart';
import 'package:ecommerce/presentation/auth/auth_wrapper.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecommerce/presentation/favorites/application/favorites_controller.dart'; // ✅ NEW
import 'package:provider/provider.dart';
import 'presentation/cart/application/cart_controller.dart';
import 'package:ecommerce/UserModel/user_model.dart';
import 'package:ecommerce/presentation/auth/login_page.dart';
// import 'package:ecommerce/authentication/registration.dart';
import 'package:ecommerce/presentation/home/home_page.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
// import 'authentication/auth_wrapper.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ecommerce/providers/auth_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    ProviderScope(
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => FavoritesController()),
          ChangeNotifierProvider(create: (_) => CartController()),
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          // tambahkan provider lain di sini jika perlu
        ],
        child: DevicePreview(
          enabled: !kReleaseMode,
          builder: (context) => const MyApp(),
        ),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Important: These two lines are required by device_preview
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      title: 'Theme Marketplace',
      home: const SignInPage(),
    );
  }
}
