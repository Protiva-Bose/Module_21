import 'package:flutter/material.dart';
import 'package:module_t_oo/core/routes/route_names.dart';

import '../../views/home/create_task_screen.dart';
import '../../views/home/home_screen.dart';
import '../../views/home/profile_details.dart';
import '../../views/home/update_profile.dart';
import '../../views/home/update_test_screen.dart';
import '../../views/login/login_screen.dart';
import '../../views/register/register_screen.dart';
import '../../views/splash/splash_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/': (context) => SplashScreen(),
    RouteName.splashScreen: (context) =>  SplashScreen(),
    RouteName.loginScreen: (context) =>  LoginScreen(),
    RouteName.registerScreen: (context) =>  RegistrationScreen(),
    RouteName.profileDetails: (context) =>  ProfileDetails(),
    RouteName.updateProfileScreen: (context) =>  UpdateProfileScreen(),
    RouteName.taskListScreen: (context) =>  TaskListScreen(),
    RouteName.createTaskScreen: (context) =>  CreateTaskScreen(),

  };
}