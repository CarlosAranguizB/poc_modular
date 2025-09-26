import 'package:dependencies/main.dart';
import 'package:module_one/main.gr.dart';

@AutoRouterConfig(
  replaceInRouteName: 'Screen',
)
class ModuleOneRouter extends RootStackRouter {
  static const String initialRoute = '/';

  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: ModuleOneRoute.page,
      initial: true,
      path: initialRoute,
    ),
  ];
}
