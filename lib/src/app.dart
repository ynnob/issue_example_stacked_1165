import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';

@StackedApp(
  routes: [],
  dependencies: [
    LazySingleton(classType: BottomSheetService),
    // Presolve(
    //   classType: AppPackageInfo,
    //   asType: PackageInfo,
    //   presolveUsing: AppPackageInfo.getInstance,
    // ),
  ],
  logger: StackedLogger(),
  locatorName: 'loc',
  locatorSetupName: 'setupLocator',
)
class App {
  /** This class has no puporse besides housing the annotation that generates the required functionality **/
}
