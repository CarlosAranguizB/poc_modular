import 'package:dependencies/main.dart';
import 'package:module_two/main.gr.dart';

@AutoRouterConfig()
class ModuleTwoRouter extends RootStackRouter {
  static const String initialRoute = '/module-two';
  static const String anotherRoute = '/module-two/another';

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: ModuleTwoRoute.page, initial: false, path: initialRoute),
  ];
}
