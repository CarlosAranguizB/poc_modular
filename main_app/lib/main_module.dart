import 'package:dependencies/main.dart';
import 'package:main_app/main_module.config.dart';
import 'package:module_one/module_one.module.dart';
import 'package:module_two/module_two.module.dart';

final getIt = GetIt.instance;

@InjectableInit(
  includeMicroPackages: true,
  externalPackageModulesBefore: [
    ExternalModule(ModuleOnePackageModule),
    ExternalModule(ModuleTwoPackageModule),
  ],
)
Future<GetIt> configureDependencies() async => await getIt.init();
