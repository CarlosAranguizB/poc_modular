import 'package:dependencies/main.dart';
import 'package:module_one/main.dart';
import 'package:module_two/main.dart';

@AutoRouterConfig()
class MainRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    ...ModuleOneRouter().routes,
    ...ModuleTwoRouter().routes,
  ];
}
