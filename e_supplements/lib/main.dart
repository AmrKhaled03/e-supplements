import 'package:e_supplements/constant/app_strings.dart';
import 'package:e_supplements/firebase_options.dart';
import 'package:e_supplements/utils/app_bindings.dart';
import 'package:e_supplements/views/screens/admin_screen.dart';
import 'package:e_supplements/views/screens/analytics_screen.dart';
import 'package:e_supplements/views/screens/cart_screen.dart';
import 'package:e_supplements/views/screens/home_screen.dart';
import 'package:e_supplements/views/screens/login_screen.dart';
import 'package:e_supplements/views/screens/product_details.dart';
import 'package:e_supplements/views/screens/products_list.dart';
import 'package:e_supplements/views/screens/products_screen.dart';
import 'package:e_supplements/views/screens/profile_screen.dart';
import 'package:e_supplements/views/screens/register_screen.dart';
import 'package:e_supplements/views/screens/splash_screen.dart';
import 'package:e_supplements/views/screens/users_list.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Supabase.initialize(
    url: 'https://wjfxtbfiziqvvzmxgspv.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6IndqZnh0YmZpemlxdnZ6bXhnc3B2Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQ1ODYyMjMsImV4cCI6MjA4MDE2MjIyM30.9X5ao5tG05f09PBhIQO1ki2kosyFkrF-uUA2QPkLaHY',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppStrings.appTitle,
      theme: ThemeData(),
      getPages: [
        GetPage(name: AppStrings.splashRoute, page: () => const SplashScreen()),
        GetPage(
          name: AppStrings.registerRoute,
          page: () => const RegisterScreen(),
        ),
        GetPage(name: AppStrings.loginRoute, page: () => const LoginScreen()),
        GetPage(name: AppStrings.homeRoute, page: () => const HomeScreen()),
        GetPage(name: AppStrings.adminRoute, page: () => const AdminScreen()),
        GetPage(
          name: AppStrings.profileRoute,
          page: () => const ProfileScreen(),
        ),
        GetPage(name: AppStrings.usersRoute, page: () => const UsersList()),
        GetPage(
          name: AppStrings.productsRoute,
          page: () => const ProductsList(),
        ),
        GetPage(
          name: AppStrings.productDetailsRoute,
          page: () => const ProductDetails(),
        ),
        GetPage(
          name: AppStrings.analyticsRoute,
          page: () => const AnalyticsScreen(),
        ),
        GetPage(
          name: AppStrings.productsListRoute,
          page: () => const ProductsScreen(),
        ),
        GetPage(name: AppStrings.cartRoute, page: () => const CartScreen()),
      ],
      initialBinding: AppBindings(),
      initialRoute: AppStrings.splashRoute,
    );
  }
}
