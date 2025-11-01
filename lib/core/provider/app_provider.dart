import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../view_models/login_screen_viewmodel.dart';
import '../../view_models/register_screen_viewmodel.dart';

class AppProviders {
  static final List<SingleChildWidget> providers = [
    // Example:
    ChangeNotifierProvider<LoginViewModel>(
      create: (context) => LoginViewModel(),
    ),
    ChangeNotifierProvider<RegisterViewModel>(
      create: (context) => RegisterViewModel(),
    ),

  ];
}
