import 'package:e_commerce/ui/screen/home_screen.dart';
import 'package:e_commerce/ui/screen/login_screen.dart';
import 'package:e_commerce/ui/screen/product_detail_screen.dart';
import 'package:e_commerce/ui/screen/signup_screen.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';
  static const product_detail_screen = '/product_detail_screen';

  static Map<String, WidgetBuilder> routes = {
    login: (_) => const LoginScreen(),
    signup: (_) => const SignupScreen(),
    home: (_) => const ShopHomePage(),
    product_detail_screen: (_) => ProductDetailScreen()
  };
}
