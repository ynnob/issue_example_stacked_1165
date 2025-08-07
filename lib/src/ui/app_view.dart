import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import 'app_viewmodel.dart';

class AppView extends StackedView<AppViewModel> {
  const AppView({super.key});

  @override
  Widget builder(BuildContext context, AppViewModel viewModel, Widget? child) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Issue App',
      navigatorKey: StackedService.navigatorKey,
      home: Container(),
    );
  }

  @override
  AppViewModel viewModelBuilder(BuildContext context) => AppViewModel();
}
