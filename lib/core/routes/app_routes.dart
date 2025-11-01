import 'package:flutter/material.dart';
import 'package:module_t_oo/core/routes/route_names.dart';

import '../../views/login/login_screen.dart';
import '../../views/register/register_screen.dart';
import '../../views/splash/splash_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/': (context) => SplashScreen(),
    RouteName.splashScreen: (context) =>  SplashScreen(),
    RouteName.loginScreen: (context) =>  LoginScreen(),
    RouteName.registerScreen: (context) =>  RegistrationScreen(),

  };
}