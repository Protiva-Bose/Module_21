import 'package:module_t_oo/view_models/task/delete_task_viewmodel.dart';
import 'package:module_t_oo/view_models/update_profile_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../view_models/login_screen_viewmodel.dart';
import '../../view_models/profile_details_viewmodel.dart';
import '../../view_models/register_screen_viewmodel.dart';
import '../../view_models/task/create_task_viewmodel.dart';
import '../../view_models/task/get_task_viewmodel.dart';
import '../../view_models/task/update_test_viewmodel.dart';
import '../../view_models/verification_viewmodel.dart';

class AppProviders {
  static final List<SingleChildWidget> providers = [
    // Example:
    ChangeNotifierProvider<LoginViewModel>(
      create: (context) => LoginViewModel(),
    ),
    ChangeNotifierProvider<RegisterViewModel>(
      create: (context) => RegisterViewModel(),
    ),
    ChangeNotifierProvider<ProfileViewModel>(
      create: (context) => ProfileViewModel(),
    ),
    ChangeNotifierProvider<UpdateProfileViewModel>(
      create: (context) => UpdateProfileViewModel(),
    ),
    ChangeNotifierProvider<TaskViewModel>(
      create: (context) => TaskViewModel(),
    ),
    ChangeNotifierProvider<CreateTaskViewModel>(
      create: (context) => CreateTaskViewModel(),
    ),
    ChangeNotifierProvider<UpdateTaskViewModel>(
      create: (context) => UpdateTaskViewModel(),
    ),

    ChangeNotifierProvider<DeleteTaskViewmodel>(
      create: (context) => DeleteTaskViewmodel(),
    ),

    ChangeNotifierProvider<VerificationViewmodel>(
      create: (context) => VerificationViewmodel(),
    ),

  ];
}
